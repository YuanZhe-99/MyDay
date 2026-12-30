import 'package:flutter_test/flutter_test.dart';
import 'package:my_day/shared/utils/json_preservation.dart';

/// Purpose: Initialize startup services and launch the app entry point.
/// Inputs: None.
/// Returns: None.
/// Side effects: May create, transform, or mutate data used by callers.
/// Notes: None.
void main() {
  test('timer extensions stay with each entry when starts coincide', () {
    const start = '2026-04-02T05:00:00.000Z';
    final source = {
      'timerHistory': [
        {'start': start, 'durationMs': 1, 'extra': 'first'},
        {'start': start, 'durationMs': 3, 'extra': 'second'},
      ],
    };
    for (final durations in [
      [1, 3],
      [3, 1],
      [3],
      [2, 1],
    ]) {
      final result = JsonPreservation.preserve(
        next: {
          'timerHistory': [
            for (final d in durations) {'start': start, 'durationMs': d},
          ],
        },
        sources: [source],
        schema: dataFilePreservationSchemas['intimacy_data.json']!,
      );
      expect(
        [for (final item in result['timerHistory'] as List) item['extra']],
        [for (final d in durations) d == 1 ? 'first' : 'second'],
      );
    }
  });

  test('preserves unknown fields without restoring removed known fields', () {
    final schema = dataFilePreservationSchemas['weight_data.json']!;
    final existing = {
      'height': 180,
      'futureTopLevel': {'enabled': true},
      'records': [
        {
          'id': 'record-1',
          'weight': 70,
          'bustCm': 88,
          'waistCm': 70,
          'hipCm': 92,
          'datetime': '2026-04-29T08:00:00.000',
          'notes': 'old note',
          'modifiedAt': '2026-04-29T08:00:00.000',
          'futureRecordField': ['keep', 'me'],
        },
      ],
    };
    final next = {
      'records': [
        {
          'id': 'record-1',
          'weight': 71,
          'datetime': '2026-04-30T08:00:00.000',
          'modifiedAt': '2026-04-30T08:00:00.000',
        },
      ],
      'reminderMode': 'none',
      'reminderGraceMinutes': 180,
      'settingsModifiedAt': '2026-04-30T08:00:00.000Z',
    };

    final preserved = JsonPreservation.preserve(
      next: next,
      sources: [existing],
      schema: schema,
    );
    final record = (preserved['records'] as List).single as Map;

    expect(preserved['futureTopLevel'], {'enabled': true});
    expect(record['futureRecordField'], ['keep', 'me']);
    expect(preserved.containsKey('height'), isFalse);
    expect(record.containsKey('notes'), isFalse);
    expect(record.containsKey('bustCm'), isFalse);
    expect(record.containsKey('waistCm'), isFalse);
    expect(record.containsKey('hipCm'), isFalse);
  });

  test('preserves unknown keys nested inside intimacy chart settings', () {
    final schema = dataFilePreservationSchemas['intimacy_data.json']!;
    final existing = {
      'partners': <dynamic>[],
      'toys': <dynamic>[],
      'records': <dynamic>[],
      'chartSettings': {
        'metrics': ['pleasure'],
        'range': '1w',
        'futureChartField': {'smoothing': 'ewma'},
      },
      'settingsModifiedAt': '2026-07-01T00:00:00.000Z',
    };
    final next = {
      'partners': <dynamic>[],
      'toys': <dynamic>[],
      'records': <dynamic>[],
      'chartSettings': {
        'metrics': ['duration', 'thrustRate'],
        'range': '1y',
      },
      'settingsModifiedAt': '2026-07-02T00:00:00.000Z',
    };

    final preserved = JsonPreservation.preserve(
      next: next,
      sources: [existing],
      schema: schema,
    );
    final chartSettings = preserved['chartSettings'] as Map<String, dynamic>;

    expect(chartSettings['metrics'], ['duration', 'thrustRate']);
    expect(chartSettings['range'], '1y');
    expect(chartSettings['futureChartField'], {'smoothing': 'ewma'});
  });
}
