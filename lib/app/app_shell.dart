import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/app/lab_scope.dart';
import 'package:flutter_cloud_lab/features/activity/presentation/controllers/activity_controller.dart';
import 'package:flutter_cloud_lab/features/activity/presentation/screens/activity_screen.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/usecases/get_dashboard_snapshot.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/usecases/get_transactions.dart';
import 'package:flutter_cloud_lab/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:flutter_cloud_lab/features/dashboard/presentation/screens/home_screen.dart';
import 'package:flutter_cloud_lab/features/settings/presentation/screens/settings_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  DashboardController? _dashboardController;
  ActivityController? _activityController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_dashboardController != null) {
      return;
    }

    final scope = LabScope.of(context);
    _dashboardController = DashboardController(
      getDashboardSnapshot: GetDashboardSnapshot(scope.repository),
      clock: scope.clock,
    )..load();
    _activityController = ActivityController(
      getTransactions: GetTransactions(scope.repository),
    )..load();
  }

  @override
  void dispose() {
    _dashboardController?.dispose();
    _activityController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dashboardController = _dashboardController;
    final activityController = _activityController;
    if (dashboardController == null || activityController == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(controller: dashboardController),
          ActivityScreen(controller: activityController),
          const SettingsScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(
            key: Key('nav-home'),
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            key: Key('nav-activity'),
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Activity',
          ),
          NavigationDestination(
            key: Key('nav-settings'),
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
