// Golden (characterization) harness for MyDay.
//
// Drives the REAL, unmodified `WebDAVService` against an in-memory fake WebDAV
// server, recording the exact request sequence into golden files. Scenarios the
// shared myapps_data harness already covers byte-identically were removed in
// v1.5.2; the six kept here are app-specific. This is PLAN
// task P0.2: post-extraction (Phase 3), the new shared engine must reproduce
// these identical sequences (invariants I1-I3). Re-run / re-record with:
//   flutter test test/golden/webdav_golden_test.dart            (verify)
//   flutter test --dart-define=GOLDEN_RECORD=true test/golden/webdav_golden_test.dart  (record)
import 'dart:convert';
import 'dart:io';
import 'package:myapps_data/myapps_data.dart' as shared;

import 'package:material_ui/material_ui.dart';
import 'package:my_day/l10n/app_localizations.dart';
import 'package:my_day/features/todo/services/todo_storage.dart';
import 'package:my_day/features/profile/services/profile_store.dart';
import 'package:my_day/shared/views/webdav_config_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' show StreamedResponse;
import 'package:http/src/client.dart' show runWithClient;
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'package:my_day/shared/services/webdav_service.dart';
import 'package:my_day/shared/services/backup_service.dart';
import 'package:my_day/app/data_modules.dart';
import 'package:myapps_data/myapps_data.dart'
    show
        Replica,
        ReplicaTimeline,
        ReplicaWorkspace,
        atomicWriteString,
        ReplicaSource,
        ReplicaActivation,
        MyAppsWebDavSyncActions;
import 'package:my_day/shared/services/webdav_privacy.dart';

import '../../packages/myapps_data/test/golden/fake_webdav_server.dart';
import '../../packages/myapps_data/test/golden/request_recorder.dart';

/// Whether to rewrite goldens instead of verifying them.
const bool _record = bool.fromEnvironment('GOLDEN_RECORD', defaultValue: false);

/// Fake application-documents provider (pattern from existing app tests).
class _FakePathProvider extends PathProviderPlatform {
  _FakePathProvider(this.documentsPath);
  final String documentsPath;
  @override
  Future<String?> getApplicationDocumentsPath() async => documentsPath;
}

/// Fixed WebDAV config pointing at the fake server.
WebDAVConfig _config() => const WebDAVConfig(
  serverUrl: 'https://golden.test/dav/files/u',
  username: 'u',
  password: 'p',
  remotePath: '/MyDay',
);

/// A full set of valid per-module data payloads. [overrides] replaces a module.
Map<String, String> _dataSet({
  Map<String, String>? overrides,
  bool sameStart = false,
}) {
  const ts = '2026-01-02T00:00:00.000Z';
  final data = <String, String>{
    'todo_data.json': const JsonEncoder.withIndent('  ').convert({
      'dailyTemplates': [],
      'oneTimeTasks': [
        {
          'id': 'task-1',
          'title': 'Task One',
          'type': 'routineOnce',
          'createdDate': '2026-01-01T00:00:00.000Z',
          'modifiedAt': ts,
        },
      ],
      'settingsModifiedAt': ts,
    }),
    'finance_data.json': const JsonEncoder.withIndent('  ').convert({
      'accounts': [
        {
          'id': 'acct-1',
          'type': 'fund',
          'bankOrApp': 'Bank',
          'name': 'Checking',
          'currency': 'CNY',
          'modifiedAt': ts,
        },
      ],
      'categories': [],
      'transactions': [],
      'subscriptions': [],
      'defaultCurrency': 'CNY',
      'settingsModifiedAt': ts,
    }),
    'exchange_rates.json': const JsonEncoder.withIndent(
      '  ',
    ).convert({'currentSnapshotId': '', 'snapshots': {}, 'lastFetchedAt': ts}),
    'intimacy_data.json': const JsonEncoder.withIndent('  ').convert({
      'partners': [
        {'id': 'partner-1', 'name': 'Partner', 'modifiedAt': ts},
      ],
      'toys': [],
      'positions': [],
      'records': [],
      'timerHistory': [
        if (sameStart) ...[
          {'start': ts, 'durationMs': 100, 'future': 1},
          {'start': '2026-01-03T00:00:00Z', 'durationMs': 300},
          {'start': ts, 'durationMs': 250, 'future': 2},
        ],
      ],
      'settingsModifiedAt': ts,
    }),
    'weight_data.json': const JsonEncoder.withIndent('  ').convert({
      'records': [
        {
          'id': 'w-1',
          'weight': 70.5,
          'datetime': '2026-01-01T08:00:00.000Z',
          'modifiedAt': ts,
        },
      ],
      'reminderMode': 'none',
      'settingsModifiedAt': ts,
    }),
  };
  data.addAll(overrides ?? const {});
  return data;
}

/// One scenario sandbox: a fresh temp dir + fresh fake server + recorder.
class _Sandbox {
  _Sandbox(this.dir, this.server, this.recorder);
  final Directory dir;
  final FakeWebDAVServer server;
  final RequestRecorder recorder;

  String get appDir => p.join(dir.path, 'MyDay');

  /// Remote path for a data file (server keys on full request path).
  String remote(String name) => '/dav/files/u/MyDay/$name';

  Future<File> dataFile(String name) async => File(p.join(appDir, name));

  /// Write all local module files from [data].
  Future<void> writeLocalData(Map<String, String> data) async {
    await Directory(appDir).create(recursive: true);
    for (final entry in data.entries) {
      await (await dataFile(entry.key)).writeAsString(entry.value);
    }
  }

  /// Seed the remote store from [data].
  void seedRemote(Map<String, String> data) {
    for (final entry in data.entries) {
      server.seed(remote(entry.key), entry.value);
    }
  }

  /// Write base snapshots from [data].
  Future<void> writeBase(Map<String, String> data) async {
    final baseDir = Directory(p.join(appDir, '.sync_base'));
    await baseDir.create(recursive: true);
    for (final entry in data.entries) {
      await File(p.join(baseDir.path, entry.key)).writeAsString(entry.value);
    }
  }

  String transcript() => GoldenTranscript(recorder.exchanges).render();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final goldensDir = Directory(p.join('test', 'golden', 'goldens', 'myday'));

  Future<_Sandbox> newSandbox() async {
    final dir = await Directory.systemTemp.createTemp('myday_golden_');
    PathProviderPlatform.instance = _FakePathProvider(dir.path);
    await WebDavPrivacy.store.acknowledge(WebDavPrivacy.noticeVersion);
    final server = FakeWebDAVServer();
    final recorder = RequestRecorder(server);
    return _Sandbox(dir, server, recorder);
  }

  Future<void> expectGolden(_Sandbox sb, String name) async {
    final file = File(p.join(goldensDir.path, '$name.txt'));
    final mismatch = await GoldenMatcher(
      file,
      record: _record,
    ).check(sb.transcript());
    expect(mismatch, isNull, reason: 'golden "$name" mismatch:\n$mismatch');
  }

  Future<T> zone<T>(_Sandbox sb, Future<T> Function() body) =>
      runWithClient(body, () => sb.recorder);

  test(
    'v2 activates the live stores, synchronizes a real edit and restarts offline',
    () async {
      final sb = await newSandbox();
      addTearDown(() => sb.dir.delete(recursive: true));
      final workspace = todoWorkspace;
      addTearDown(workspace.close);
      final config = _config();
      final data = _dataSet(
        sameStart: true,
        overrides: {profileFileName: '{"displayName":"Example"}'},
      );
      await Directory(sb.appDir).create(recursive: true);
      for (final entry in data.entries) {
        await File(p.join(sb.appDir, entry.key)).writeAsString(entry.value);
      }
      await WebDAVService.saveConfig(config.copyWith(autoSync: true));
      await zone(sb, () async {
        expect(
          await workspace.inspect(config, authorized: WebDavPrivacy.allowed),
          isNull,
        );
        final preview = await workspace.prepare(
          config,
          ReplicaSource.local,
          authorized: WebDavPrivacy.allowed,
        );
        try {
          expect(
            preview.counts.keys.toSet(),
            todoModuleRegistry.byModuleId.keys.toSet(),
          );
          expect(preview.counts['intimacy'], 4);
          await preview.activate();
        } finally {
          await preview.dispose();
        }
        expect((await WebDAVService.loadConfig())!.autoSync, isFalse);
        final timers = await sb.dataFile(intimacyDataFileName);
        expect(
          jsonDecode((await workspace.read(timers))!),
          jsonDecode(data[intimacyDataFileName]!),
        );
        final secondDir = await Directory(
          p.join(sb.dir.path, 'second'),
        ).create();
        final second = ReplicaWorkspace(
          'myday',
          todoReplicaMigration,
          TodoStorageAdapter(appDir: () async => secondDir),
        );
        addTearDown(second.close);
        final remote = await second.inspect(
          config,
          authorized: WebDavPrivacy.allowed,
        );
        final join = await second.prepare(
          config,
          ReplicaSource.registered,
          dataset: remote,
          authorized: WebDavPrivacy.allowed,
        );
        try {
          await join.activate();
        } finally {
          await join.dispose();
        }
        final other = File(p.join(secondDir.path, intimacyDataFileName));
        expect(
          jsonDecode((await second.read(other))!),
          jsonDecode(data[intimacyDataFileName]!),
        );
        final repeated = data[intimacyDataFileName]!;
        final distinct = jsonDecode(repeated) as Map<String, dynamic>;
        (distinct['timerHistory'] as List).removeLast();
        for (final changed in [jsonEncode(distinct), repeated]) {
          final current = await workspace.read(timers);
          expect(jsonDecode(current!), isNot(jsonDecode(changed)));
          await workspace.write(timers, changed, atomicWriteString);
          expect((await WebDAVService.sync(config)).success, isTrue);
          expect(
            (await second.synchronize(
              config,
              authorized: WebDavPrivacy.allowed,
            )).success,
            isTrue,
          );
          expect(jsonDecode((await second.read(other))!), jsonDecode(changed));
        }
        expect(sb.server.files.containsKey(sb.remote('v2/ROOT.json')), isTrue);
        expect((await WebDAVService.forceUpload(config)).success, isFalse);
        expect((await WebDAVService.forceDownload(config)).success, isFalse);
        final before = workspace.state.value!.revision;
        final original = (await TodoStorage.load())!;
        await TodoStorage.save(
          TodoData.fromJson({...original.toJson(), 'morningReminderHour': 9}),
        );
        expect(workspace.state.value!.revision, before + 1);
        await ProfileStore.setName('Offline name');
        expect(workspace.state.value!.pending, greaterThan(0));
        await workspace.close();
        expect((await ProfileStore.load()).displayName, 'Offline name');
        expect((await TodoStorage.load())!.morningReminderHour, 9);
        final sync = await WebDAVService.sync(config);
        expect(sync.success, isTrue, reason: sync.error);
        expect(workspace.state.value!.pending, 0);
        final previous = sb.recorder.exchanges.length;
        expect((await WebDAVService.sync(config)).success, isTrue);
        expect(sb.recorder.exchanges.length, previous + 1);
        expect(sb.recorder.exchanges.last.path, endsWith('CURRENT.json'));
        for (final entry in data.entries) {
          expect(
            await File(p.join(sb.appDir, entry.key)).readAsString(),
            entry.value,
          );
        }
        expect(
          sb.server.files.keys.every(
            (path) => path.startsWith(sb.remote('v2/')),
          ),
          isTrue,
        );
      });
    },
  );

  // Keep the application's singleton write queue on one test clock across locales.
  testWidgets('open v2 wizard and activate an isolated library for each locale', (
    tester,
  ) async {
    for (final locale in AppLocalizations.supportedLocales) {
      final labels = await AppLocalizations.delegate.load(locale);
      final sb = (await tester.runAsync(newSandbox))!;
      addTearDown(() => sb.dir.delete(recursive: true));
      try {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(320, 780);
        addTearDown(tester.view.reset);
        await tester.runAsync(() => WebDAVService.saveConfig(_config()));
        await zone(sb, () async {
          await tester.pumpWidget(
            MaterialApp(
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(1.6)),
                child: child!,
              ),
              home: const WebDAVConfigPage(),
            ),
          );
          Future<void> waitFor(Finder finder) async {
            for (var i = 0; i < 300 && finder.evaluate().isEmpty; i++) {
              await tester.runAsync(
                () => Future<void>.delayed(const Duration(milliseconds: 10)),
              );
              await tester.pump(const Duration(milliseconds: 40));
            }
            expect(
              finder,
              findsWidgets,
              reason: tester
                  .widgetList<Text>(find.byType(Text))
                  .map((t) => t.data)
                  .join(' '),
            );
            await tester.pump(const Duration(milliseconds: 450));
          }

          Future<void> press(String key) async {
            final button = find.byKey(ValueKey(key));
            await waitFor(button);
            await tester.ensureVisible(button);
            await tester.pump();
            await tester.tap(button);
            await tester.pump();
          }

          await waitFor(find.byKey(const ValueKey('replica-open')));
          expect(find.byType(MyAppsWebDavSyncActions), findsNothing);
          expect(find.byType(shared.MyAppsWebDavAutoSync), findsNothing);
          expect(
            labels.replicaTitle,
            isNot(matches(RegExp(r'v[12]|新版|旧版|舊版', caseSensitive: false))),
          );
          await press('replica-open');
          expect(find.textContaining('/v2/'), findsNothing);
          expect(sb.recorder.exchanges, isEmpty);
          sb.server.injectFault(
            (method, path) => method == 'PUT' && path.contains('/v2/probe-'),
            () => StreamedResponse(
              Stream.value(utf8.encode('private response body')),
              423,
            ),
          );
          await press('replica-next');
          await waitFor(
            find.text(
              '${labels.replicaCheck} · PUT · HTTP 423\n${labels.replicaLocked}',
            ),
          );
          expect(find.textContaining('private response body'), findsNothing);
          expect(sb.server.files, isEmpty);
          expect(todoWorkspace.state.value, isNull);
          sb.server.clearFaults();
          await press('replica-next');
          await press('replica-local');
          await waitFor(find.text(labels.replicaInitialize));
          expect(
            sb.server.files.containsKey(sb.remote('v2/ROOT.json')),
            isFalse,
          );
          await press('replica-next');
          await waitFor(find.text(labels.replicaReady));
          expect(todoWorkspace.state.value?.dataset, isNotNull);
          final actions = find.byType(MyAppsWebDavSyncActions);
          await tester.scrollUntilVisible(
            actions,
            240,
            scrollable: find.byType(Scrollable).first,
          );
          await tester.pump();
          expect(
            tester.widget<MyAppsWebDavSyncActions>(actions).syncLabel,
            labels.settingsWebDAVSyncNow,
          );
          expect(find.byIcon(Icons.upload), findsNothing);
          expect(find.byIcon(Icons.download), findsNothing);
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(seconds: 1));
          expect(tester.takeException(), isNull);
        });
      } finally {
        var closed = false;
        final closing = todoWorkspace.close().whenComplete(() => closed = true);
        for (var turn = 0; turn < 150 && !closed; turn++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 10)),
          );
          await tester.pump(const Duration(milliseconds: 20));
        }
        expect(closed, isTrue);
        await closing;
      }
    }
  });

  test(
    'v2 and incremental backup preserve repeated timer starts in all six modules',
    () async {
      final dir = await Directory.systemTemp.createTemp('day-replica-');
      addTearDown(() => dir.delete(recursive: true));
      final db = await Replica.open(
        Directory(p.join(dir.path, 'live')),
        appId: 'myday',
      );
      addTearDown(db.close);
      final data = _dataSet(
        sameStart: true,
        overrides: {profileFileName: '{"displayName":"Example"}'},
      );
      await todoReplicaMigration.importInto(
        db,
        readModule: (name) async => data[name],
        readImage: (_) async => throw StateError('Unexpected image'),
      );
      final timeline = ReplicaTimeline(
        db,
        Directory(p.join(dir.path, 'archive')),
      );
      final snapshot = await timeline.preview((await timeline.archive())!.id);
      final previous = BackupService.appDirProvider;
      addTearDown(() {
        BackupService.appDirProvider = previous;
      });
      BackupService.appDirProvider = () async => dir;
      for (final entry in data.entries) {
        await File(p.join(dir.path, entry.key)).writeAsString(entry.value);
      }
      final item = (await BackupService.createBackup())!;
      expect((await BackupService.createBackup())!.path, item.path);
      expect(await BackupService.getBackupModules(item), hasLength(6));
      expect(
        (await BackupService.listBackups()).single.changedRecords,
        isNotNull,
      );
      final file = File(p.join(dir.path, intimacyDataFileName));
      final empty = _dataSet()[intimacyDataFileName]!;
      await file.writeAsString(empty);
      final newer = (await BackupService.createBackup())!;
      expect(newer.path, isNot(item.path));
      expect((await BackupService.restoreBackup(item)).ok, isTrue);
      expect(
        jsonDecode(
          await File(p.join(dir.path, intimacyDataFileName)).readAsString(),
        ),
        jsonDecode(data[intimacyDataFileName]!),
      );
      expect((await BackupService.restoreBackup(newer)).ok, isTrue);
      expect(jsonDecode(await file.readAsString()), jsonDecode(empty));
      for (final module in todoModuleRegistry.modules) {
        expect(
          jsonDecode(
            todoReplicaMigration.document(module.moduleId, snapshot.rows)!,
          ),
          jsonDecode(data[module.fileName]!),
          reason: module.moduleId,
        );
      }
    },
  );

  test(
    'a saved connection cannot start file sync or overwrite either side',
    () async {
      final sb = await newSandbox();
      addTearDown(() => sb.dir.delete(recursive: true));
      final config = _config().copyWith(autoSync: true);
      await WebDAVService.saveConfig(config);
      await zone(sb, () async {
        expect((await WebDAVService.sync(config)).success, isFalse);
        expect((await WebDAVService.forceUpload(config)).success, isFalse);
        expect((await WebDAVService.forceDownload(config)).success, isFalse);
      });
      expect(sb.recorder.exchanges, isEmpty);
      expect(sb.server.files, isEmpty);
    },
  );

  // Retain the file-engine transcripts independently of the application entry point.
  final fileEngine = shared.WebDavSyncEngine(
    storage: const TodoStorageAdapter(),
    modules: todoModuleRegistry,
    defaultRemotePath: todoDefaultRemotePath,
  );

  group('webdav sync request-sequence goldens', () {
    test('first sync (local data, empty remote)', () async {
      final sb = await newSandbox();
      await sb.writeLocalData(_dataSet());
      final result = await zone(sb, () => fileEngine.sync(_config()));
      expect(result.success, isTrue, reason: result.error);
      await expectGolden(sb, 'sync_first');
      expect(
        sb.server.readText(sb.remote('todo_data.json')),
        contains('Task One'),
      );
      await sb.dir.delete(recursive: true);
    });

    test('local-only change (upload merged)', () async {
      final sb = await newSandbox();
      final base = _dataSet();
      final local = _dataSet(
        overrides: {
          'weight_data.json': const JsonEncoder.withIndent('  ').convert({
            'records': [
              {
                'id': 'w-1',
                'weight': 71.0,
                'datetime': '2026-01-01T08:00:00.000Z',
                'modifiedAt': '2026-01-03T00:00:00.000Z',
              },
              {
                'id': 'w-2',
                'weight': 72.0,
                'datetime': '2026-01-02T08:00:00.000Z',
                'modifiedAt': '2026-01-03T00:00:00.000Z',
              },
            ],
            'reminderMode': 'none',
            'settingsModifiedAt': '2026-01-02T00:00:00.000Z',
          }),
        },
      );
      await sb.writeLocalData(local);
      sb.seedRemote(base);
      await sb.writeBase(base);
      final result = await zone(sb, () => fileEngine.sync(_config()));
      expect(result.success, isTrue, reason: result.error);
      await expectGolden(sb, 'sync_local_change');
      expect(
        sb.server.readText(sb.remote('weight_data.json')),
        contains('w-2'),
      );
      await sb.dir.delete(recursive: true);
    });

    test('remote-only change (download)', () async {
      final sb = await newSandbox();
      final base = _dataSet();
      final remote = _dataSet(
        overrides: {
          'todo_data.json': const JsonEncoder.withIndent('  ').convert({
            'dailyTemplates': [],
            'oneTimeTasks': [
              {
                'id': 'task-1',
                'title': 'Task One',
                'type': 'routineOnce',
                'createdDate': '2026-01-01T00:00:00.000Z',
                'modifiedAt': '2026-01-02T00:00:00.000Z',
              },
              {
                'id': 'task-remote',
                'title': 'Remote Task',
                'type': 'routineOnce',
                'createdDate': '2026-01-01T00:00:00.000Z',
                'modifiedAt': '2026-01-03T00:00:00.000Z',
              },
            ],
            'settingsModifiedAt': '2026-01-02T00:00:00.000Z',
          }),
        },
      );
      await sb.writeLocalData(base);
      sb.seedRemote(remote);
      await sb.writeBase(base);
      final result = await zone(sb, () => fileEngine.sync(_config()));
      expect(result.success, isTrue, reason: result.error);
      await expectGolden(sb, 'sync_remote_change');
      expect(
        (await sb.dataFile('todo_data.json')).readAsStringSync(),
        contains('Remote Task'),
      );
      await sb.dir.delete(recursive: true);
    });

    test('true conflict then finalize', () async {
      final sb = await newSandbox();
      final base = _dataSet();
      final local = _dataSet(
        overrides: {
          'weight_data.json': const JsonEncoder.withIndent('  ').convert({
            'records': [
              {
                'id': 'w-1',
                'weight': 71.0,
                'datetime': '2026-01-01T08:00:00.000Z',
                'modifiedAt': '2026-01-05T00:00:00.000Z',
              },
            ],
            'reminderMode': 'none',
            'settingsModifiedAt': '2026-01-02T00:00:00.000Z',
          }),
        },
      );
      final remote = _dataSet(
        overrides: {
          'weight_data.json': const JsonEncoder.withIndent('  ').convert({
            'records': [
              {
                'id': 'w-1',
                'weight': 72.0,
                'datetime': '2026-01-01T08:00:00.000Z',
                'modifiedAt': '2026-01-06T00:00:00.000Z',
              },
            ],
            'reminderMode': 'none',
            'settingsModifiedAt': '2026-01-02T00:00:00.000Z',
          }),
        },
      );
      await sb.writeLocalData(local);
      sb.seedRemote(remote);
      await sb.writeBase(base);

      // Recovery is offered only for an unresolved operation on this endpoint.
      final module = todoModuleRegistry.modules.first;
      await const shared.SyncJournalStore().writePendingConflicts(
        Directory(sb.appDir),
        [
          shared.PersistedPendingConflict(
            moduleId: module.moduleId,
            fileName: module.fileName,
            conflictIds: const ['pending'],
            localHash: 'local',
            remoteHash: 'remote',
            detectedAt: DateTime.utc(2026),
          ),
        ],
      );
      expect(await todoWorkspace.needsRecovery(), isTrue);
      final syncResult = await zone(sb, () => WebDAVService.sync(_config()));
      expect(
        syncResult.pending,
        isNotNull,
        reason: 'both-changed-different must conflict',
      );

      // Resolve: choose the remote record for each conflict id.
      final resolutions = <String, dynamic>{
        for (final c in syncResult.pending!.allConflicts) c.id: c.remoteRecord,
      };
      final fin = await zone(
        sb,
        () => WebDAVService.finalizePendingSync(
          _config(),
          syncResult.pending!,
          resolutions,
        ),
      );
      expect(fin, isTrue);
      expect(await todoWorkspace.needsRecovery(), isFalse);
      await expectGolden(sb, 'sync_conflict_finalize');
      expect(
        sb.server.readText(sb.remote('weight_data.json')),
        contains('72.0'),
      );
      await sb.dir.delete(recursive: true);
    });

    test('force upload', () async {
      final sb = await newSandbox();
      await sb.writeLocalData(_dataSet());
      // Remote holds stale content that force upload must overwrite.
      sb.seedRemote(
        _dataSet(
          overrides: {
            'weight_data.json': '{"records":[],"reminderMode":"none"}',
          },
        ),
      );
      final result = await zone(sb, () => fileEngine.forceUpload(_config()));
      expect(result.success, isTrue, reason: result.error);
      await expectGolden(sb, 'force_upload');
      expect(
        sb.server.readText(sb.remote('weight_data.json')),
        contains('w-1'),
      );
      await sb.dir.delete(recursive: true);
    });

    test('image add on each side (additive image sync)', () async {
      final sb = await newSandbox();
      // Local finance account references cover_local.jpg; remote intimacy
      // partner references cover_remote.jpg.
      final local = _dataSet(
        overrides: {
          'finance_data.json': const JsonEncoder.withIndent('  ').convert({
            'accounts': [
              {
                'id': 'acct-1',
                'type': 'fund',
                'bankOrApp': 'Bank',
                'name': 'Checking',
                'currency': 'CNY',
                'imagePath': 'cover_local.jpg',
                'modifiedAt': '2026-01-02T00:00:00.000Z',
              },
            ],
            'categories': [],
            'transactions': [],
            'subscriptions': [],
            'defaultCurrency': 'CNY',
            'settingsModifiedAt': '2026-01-02T00:00:00.000Z',
          }),
        },
      );
      final remote = _dataSet(
        overrides: {
          'intimacy_data.json': const JsonEncoder.withIndent('  ').convert({
            'partners': [
              {
                'id': 'partner-1',
                'name': 'Partner',
                'imagePath': 'cover_remote.jpg',
                'modifiedAt': '2026-01-02T00:00:00.000Z',
              },
            ],
            'toys': [],
            'positions': [],
            'records': [],
            'timerHistory': [],
            'settingsModifiedAt': '2026-01-02T00:00:00.000Z',
          }),
        },
      );
      await sb.writeLocalData(local);
      final imgDir = Directory(p.join(sb.appDir, 'images'));
      await imgDir.create(recursive: true);
      await File(
        p.join(imgDir.path, 'cover_local.jpg'),
      ).writeAsBytes([1, 2, 3]);
      sb.seedRemote(remote);
      sb.server.seed(sb.remote('images/cover_remote.jpg'), [9, 9, 9]);
      await sb.writeBase(local);
      final result = await zone(sb, () => fileEngine.sync(_config()));
      expect(result.success, isTrue, reason: result.error);
      await expectGolden(sb, 'sync_image_add_both_sides');
      expect(sb.server.exists(sb.remote('images/cover_local.jpg')), isTrue);
      expect(
        await File(p.join(imgDir.path, 'cover_remote.jpg')).exists(),
        isTrue,
      );
      await sb.dir.delete(recursive: true);
    });
  });
}
