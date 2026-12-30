// Opt-in integration test. Use only a disposable localhost Nextcloud account
// named fixture. Remove the account with the test server after the run.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:my_day/app/data_modules.dart';
import 'package:myapps_data/myapps_data.dart';

/// Record response classes for the disposable fixture without logging its
/// credentials, server response, object names or authorization headers.
final class _Trace extends http.BaseClient {
  final _http = http.Client();
  final calls = <String>[];

  /// Purpose: Record method, object class and status. Inputs: A direct request.
  /// Returns: The original response. Side effects: Loopback I/O only.
  /// Notes: Never record headers, request paths or response bodies.
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (request.url.host != '127.0.0.1' || request.followRedirects) {
      throw StateError('Only direct loopback requests are permitted');
    }
    final response = await _http.send(request);
    final kind = request.url.pathSegments.last.startsWith('probe-')
        ? 'probe'
        : request.url.path.endsWith('ROOT.json')
        ? 'registration'
        : request.url.path.endsWith('CURRENT.json')
        ? 'manifest'
        : request.method == 'MKCOL'
        ? 'folder'
        : 'object';
    calls.add('${request.method} $kind ${response.statusCode}');
    return response;
  }

  /// Purpose: Release loopback connections. Inputs: None. Returns: None.
  /// Side effects: Closes the HTTP client. Notes: Called during test teardown.
  @override
  void close() => _http.close();
}

/// Purpose: Exercise MyDay setup, registration, a second device and an edit.
/// Inputs: REPLICA_DAV_PORT and REPLICA_DAV_PASSWORD for a local fixture.
/// Returns: Test assertions. Side effects: Uses a unique disposable collection.
/// Notes: The entire synthetic account is owned by the test server fixture.
void main() {
  test('MyDay on a disposable Nextcloud files endpoint', () async {
    final port = int.parse(Platform.environment['REPLICA_DAV_PORT']!);
    final password = Platform.environment['REPLICA_DAV_PASSWORD']!;
    final trace = _Trace();
    addTearDown(trace.close);
    final root = await Directory.systemTemp.createTemp('myday-nc-');
    addTearDown(() => root.delete(recursive: true));
    Future<bool> consent() async => true;
    Future<ReplicaWorkspace> device(String name) async {
      final dir = await Directory('${root.path}/$name').create();
      final w = ReplicaWorkspace(
        'myday',
        todoReplicaMigration,
        TodoStorageAdapter(appDir: () async => dir),
        client: trace,
      );
      addTearDown(w.close);
      return w;
    }

    final folder = 'MyDay-${root.path.split(Platform.pathSeparator).last}';
    final config = WebDAVConfig(
      serverUrl: 'http://127.0.0.1:$port/remote.php/dav/files/fixture',
      username: 'fixture',
      password: password,
      remotePath: '/$folder/同步 测试/MyDay',
    );
    final a = await device('a'), b = await device('b');
    final repeat = int.parse(
      Platform.environment['REPLICA_DAV_CHECKS'] ?? '1',
    ).clamp(1, 20);
    final note = File('${root.path}/a/$profileFileName');
    await note.writeAsString(jsonEncode({'displayName': 'first'}));
    try {
      for (var i = 1; i < repeat; i++) {
        expect(await a.inspect(config, authorized: consent), isNull);
      }
      for (final w in [a, b]) {
        final id = await w.inspect(config, authorized: consent);
        expect(id == null, identical(w, a));
        final candidate = await w.prepare(
          config,
          id == null ? ReplicaSource.local : ReplicaSource.registered,
          dataset: id,
          authorized: consent,
        );
        try {
          await candidate.activate();
        } finally {
          await candidate.dispose();
        }
      }
      for (final name in ['second', 'third', 'fourth']) {
        await a.write(
          note,
          jsonEncode({'displayName': name}),
          atomicWriteString,
        );
        final result = await a.synchronize(config, authorized: consent);
        expect(result.success, isTrue, reason: result.error);
      }
      expect(
        (await b.synchronize(config, authorized: consent)).success,
        isTrue,
      );
      final before = trace.calls.length;
      expect(
        (await b.synchronize(config, authorized: consent)).success,
        isTrue,
      );
      expect(trace.calls.skip(before), ['GET manifest 304']);
      final read = await b.read(File('${root.path}/b/$profileFileName'));
      expect(jsonDecode(read!)['displayName'], 'fourth');
      expect(jsonDecode(await note.readAsString())['displayName'], 'first');
      expect(a.state.value!.pending, 0);
      expect(a.state.value!.dataset, b.state.value!.dataset);
      expect(
        trace.calls.where((c) => c == 'DELETE probe 204'),
        hasLength(repeat + 1),
      );
    } finally {
      final counts = <String, int>{};
      for (final call in trace.calls) {
        counts.update(call, (n) => n + 1, ifAbsent: () => 1);
      }
      // ignore: avoid_print
      print(
        '$counts\nLast requests ${trace.calls.reversed.take(12).toList().reversed.join(' | ')}',
      );
    }
  }, timeout: const Timeout(Duration(minutes: 3)));
}
