import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_day/features/settings/views/settings_page.dart';
import 'package:my_day/shared/views/backup_page.dart';
import 'package:my_day/l10n/app_localizations.dart';
import 'package:my_day/shared/services/backup_service.dart';
import 'package:my_day/shared/views/webdav_config_page.dart';
import 'package:myapps_data/myapps_data.dart'
    show MyAppsBackupTimeline, MyAppsWebDavSettings;

import 'layout_test_helpers.dart';

/// Purpose: Test that the Settings page keeps its section list on screen and
/// hosts second-level pages beside it when the window has the shape for it.
/// Inputs: None.
/// Returns: None.
/// Side effects: Creates temporary files under the test temp directory.
/// Notes: See `layout_test_helpers.dart` for why this is its own file, why the
/// locale is Chinese, and why every viewport is pinned. The `VerticalDivider`
/// between the panes is the marker, because it exists only in the two-pane
/// arrangement.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets(
      'backup and WebDAV controls fit a narrow pane with large text ($locale)',
      (tester) async {
        final dir = await seedAppDir(tester, const {});
        addTearDown(() => deleteQuietly(dir));
        BackupService.appDirProvider = () async => dir;
        addTearDown(() => BackupService.appDirProvider = null);
        final folder = Directory('${dir.path}/backups')
          ..createSync(recursive: true);
        final bundle = File('${folder.path}/backup_20261228_131500.json');
        bundle.writeAsStringSync(
          jsonEncode({
            '_backupFormat': 2,
            for (final file in BackupService.modules.keys) file: '{}',
          }),
        );
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(320, 780);
        addTearDown(tester.view.reset);
        addTearDown(() => tester.pumpWidget(const SizedBox.shrink()));

        // Wait for real file I/O without waiting for an indeterminate spinner.
        Future<void> waitFor(Finder target) async {
          for (var i = 0; i < 150 && target.evaluate().isEmpty; i++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 10)),
            );
            await tester.pump(const Duration(milliseconds: 50));
          }
          expect(target, findsWidgets);
        }

        Widget localized(Widget page) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: locale,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.6)),
            child: child!,
          ),
          home: page,
        );

        await tester.pumpWidget(localized(const BackupPage()));
        await waitFor(find.byType(MyAppsBackupTimeline));
        final context = tester.element(find.byType(BackupPage));
        final labels = AppLocalizations.of(context)!;
        expect(Localizations.localeOf(context), locale);
        expect(find.text(labels.backupCreateNow), findsOneWidget);
        await tester.ensureVisible(find.text(labels.backupAutoDaily));
        await tester.pumpAndSettle();
        expect(find.text(labels.backupAutoDaily).hitTestable(), findsOneWidget);

        expect(find.byType(SwitchListTile), findsOneWidget);
        expect(find.byType(FilterChip), findsNothing);
        final menu = find.byType(PopupMenuButton<bool>);
        await tester.scrollUntilVisible(
          menu.hitTestable(),
          260,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(menu.hitTestable());
        await tester.pumpAndSettle();
        await tester.tap(find.text(labels.backupRestore));
        await waitFor(find.byType(CheckboxListTile));
        // The timeline keeps its busy indicator running under both dialogs.
        await tester.pump(const Duration(milliseconds: 400));
        expect(
          find.byType(CheckboxListTile),
          findsNWidgets(BackupService.modules.length + 1),
        );

        await tester.ensureVisible(find.byType(CheckboxListTile).last);
        await tester.pump();
        expect(
          find.byType(CheckboxListTile).last.hitTestable(),
          findsOneWidget,
        );
        await tester.tap(find.text(labels.backupRestore));
        await waitFor(find.text(labels.backupRestoreWarning));
        await tester.pump(const Duration(milliseconds: 400));
        expect(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text(
              const TimeOfDay(hour: 13, minute: 15).format(context),
            ),
          ),
          findsOneWidget,
        );
        await tester.ensureVisible(find.text(labels.backupRestoreWarning));
        await tester.pump();
        expect(
          find.text(labels.backupRestoreWarning).hitTestable(),
          findsOneWidget,
        );
        await tester.tap(find.text(labels.commonCancel));
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsNothing);

        await tester.pumpWidget(localized(const WebDAVConfigPage()));
        await waitFor(find.byType(MyAppsWebDavSettings));
        final testConnection = find.text(labels.settingsWebDAVTestConnection);
        await tester.scrollUntilVisible(
          testConnection.hitTestable(),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(testConnection.hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('a phone shows only the section list', (tester) async {
    final dir = await seedAppDir(tester, const {});
    addTearDown(() => deleteQuietly(dir));

    await pumpAdaptivePage(tester, const SettingsPage(), const Size(412, 915));

    expect(find.byType(VerticalDivider), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a phone in landscape also shows only the list', (tester) async {
    final dir = await seedAppDir(tester, const {});
    addTearDown(() => deleteQuietly(dir));

    await pumpAdaptivePage(tester, const SettingsPage(), const Size(915, 412));

    expect(find.byType(VerticalDivider), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an unfolded Fold 8 in landscape shows a placeholder pane', (
    tester,
  ) async {
    final dir = await seedAppDir(tester, const {});
    addTearDown(() => deleteQuietly(dir));

    await pumpAdaptivePage(tester, const SettingsPage(), const Size(932, 704));

    expect(find.byType(VerticalDivider), findsOneWidget);
    expect(find.text('从左侧列表中选择一项'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a Fold 8 in portrait stays on one pane', (tester) async {
    final dir = await seedAppDir(tester, const {});
    addTearDown(() => deleteQuietly(dir));

    await pumpAdaptivePage(tester, const SettingsPage(), const Size(704, 932));

    expect(find.byType(VerticalDivider), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tapping a row fills the detail pane and keeps the list', (
    tester,
  ) async {
    final dir = await seedAppDir(tester, const {});
    addTearDown(() => deleteQuietly(dir));

    await pumpAdaptivePage(tester, const SettingsPage(), const Size(1440, 900));

    // The Data section sits below the fold in the left pane. ensureVisible
    // scrolls the row's own ancestor scrollable, rather than whichever one
    // happens to come first in the tree.
    final backupRow = find.ancestor(
      of: find.byIcon(Icons.backup_outlined),
      matching: find.byType(ListTile),
    );
    await tester.scrollUntilVisible(
      backupRow,
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    // scrollUntilVisible stops as soon as the row is *built*, which can be
    // inside the cache extent and still off screen; ensureVisible then brings
    // it into the viewport so the tap actually lands on it.
    await tester.ensureVisible(backupRow);
    await tester.pump();
    await tester.tap(backupRow);
    await settleAdaptivePage(tester);

    // The hosted page renders, and the settings list is still beside it —
    // which is the whole point of the two-pane layout.
    expect(find.byType(BackupPage), findsOneWidget);
    // The row that was tapped is still on screen beside the page it opened;
    // on a phone the same tap replaces the whole screen instead.
    expect(backupRow, findsOneWidget);
  });

  testWidgets('a hosted page grows no back arrow of its own', (tester) async {
    // A nested Navigator holding one route reports canPop == false, which is
    // what lets the same page be pushed full-screen on a phone and embedded
    // here without a change.
    final dir = await seedAppDir(tester, const {});
    addTearDown(() => deleteQuietly(dir));

    await pumpAdaptivePage(tester, const SettingsPage(), const Size(1440, 900));
    final backupRow = find.ancestor(
      of: find.byIcon(Icons.backup_outlined),
      matching: find.byType(ListTile),
    );
    await tester.scrollUntilVisible(
      backupRow,
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    // scrollUntilVisible stops as soon as the row is *built*, which can be
    // inside the cache extent and still off screen; ensureVisible then brings
    // it into the viewport so the tap actually lands on it.
    await tester.ensureVisible(backupRow);
    await tester.pump();
    await tester.tap(backupRow);
    await settleAdaptivePage(tester);

    expect(find.byType(BackButton), findsNothing);
  });
}
