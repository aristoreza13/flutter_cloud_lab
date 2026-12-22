import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/app/cloud_lab_app.dart';
import 'package:flutter_cloud_lab/core/theme/theme_controller.dart';
import 'package:flutter_cloud_lab/features/dashboard/data/datasources/lab_local_data_source.dart';
import 'package:flutter_cloud_lab/features/dashboard/data/repositories/lab_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ThemeController themeController;
  late LabRepositoryImpl repository;

  setUp(() {
    themeController = ThemeController(initialMode: ThemeMode.light);
    repository = const LabRepositoryImpl(dataSource: LabLocalDataSource());
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    Size size = const Size(390, 844),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      CloudLabApp(
        repository: repository,
        themeController: themeController,
        clock: () => DateTime(2026, 12, 22, 21),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('home dashboard shows welcome, stats, and recent transactions', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.text('Cloud Lab'), findsWidgets);
    expect(find.byKey(const Key('welcome-header')), findsOneWidget);
    expect(find.text('Good evening'), findsOneWidget);
    expect(find.text('Alex'), findsOneWidget);
    expect(find.byKey(const Key('stats-grid')), findsOneWidget);
    expect(find.byKey(const Key('stat-balance')), findsOneWidget);
    expect(find.text(r'$3,276.11'), findsOneWidget);
    expect(find.text('Recent transactions'), findsOneWidget);
    expect(find.text('Cloud storage renewal'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets(
    'bottom navigation switches between Home, Activity, and Settings',
    (tester) async {
      await pumpApp(tester);

      await tester.tap(find.text('Activity'));
      await tester.pumpAndSettle();
      expect(find.text('Activity'), findsWidgets);
      expect(find.byKey(const Key('filter-all')), findsOneWidget);
      expect(find.text('Lab grant deposit'), findsOneWidget);

      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Appearance'), findsOneWidget);
      expect(find.byKey(const Key('theme-dark')), findsOneWidget);
    },
  );

  testWidgets('activity filters narrow the transaction list', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Activity'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('filter-income')));
    await tester.pumpAndSettle();
    expect(find.text('Lab grant deposit'), findsOneWidget);
    expect(find.text('Cloud storage renewal'), findsNothing);

    await tester.tap(find.byKey(const Key('filter-pending')));
    await tester.pumpAndSettle();
    expect(find.text('Simulator credits'), findsOneWidget);
    expect(find.text('Lab grant deposit'), findsNothing);
  });

  testWidgets('settings can switch the app into dark theme', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('theme-dark')));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(themeController.mode, ThemeMode.dark);

    final context = tester.element(find.text('Appearance'));
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('wide layouts keep the dashboard readable', (tester) async {
    await pumpApp(tester, size: const Size(1024, 768));

    expect(find.byKey(const Key('welcome-header')), findsOneWidget);
    expect(find.byKey(const Key('stat-income')), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });
}
