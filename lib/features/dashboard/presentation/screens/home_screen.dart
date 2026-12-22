import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:flutter_cloud_lab/features/dashboard/presentation/widgets/stats_grid.dart';
import 'package:flutter_cloud_lab/features/dashboard/presentation/widgets/transaction_tile.dart';
import 'package:flutter_cloud_lab/features/dashboard/presentation/widgets/welcome_header.dart';
import 'package:flutter_cloud_lab/shared/widgets/responsive_page.dart';
import 'package:flutter_cloud_lab/shared/widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.controller});

  final DashboardController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cloud Lab')),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          if (controller.isLoading && controller.snapshot == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage != null && controller.snapshot == null) {
            return Center(child: Text(controller.errorMessage!));
          }

          final snapshot = controller.snapshot;
          if (snapshot == null) {
            return const SizedBox.shrink();
          }

          return ResponsivePage(
            child: ListView(
              children: [
                WelcomeHeader(
                  greeting: controller.greeting,
                  userName: snapshot.userName,
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Statistics'),
                const SizedBox(height: 12),
                StatsGrid(stats: snapshot.stats),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Recent transactions'),
                const SizedBox(height: 8),
                ...snapshot.recentTransactions.map(
                  (transaction) => TransactionTile(transaction: transaction),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
