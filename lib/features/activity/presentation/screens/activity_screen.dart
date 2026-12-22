import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/features/activity/domain/activity_filter.dart';
import 'package:flutter_cloud_lab/features/activity/presentation/controllers/activity_controller.dart';
import 'package:flutter_cloud_lab/features/dashboard/presentation/widgets/transaction_tile.dart';
import 'package:flutter_cloud_lab/shared/widgets/responsive_page.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key, required this.controller});

  final ActivityController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Activity')),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          if (controller.isLoading && controller.visibleTransactions.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage != null &&
              controller.visibleTransactions.isEmpty) {
            return Center(child: Text(controller.errorMessage!));
          }

          final transactions = controller.visibleTransactions;

          return ResponsivePage(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _FilterChip(
                      key: const Key('filter-all'),
                      label: 'All',
                      selected: controller.filter == ActivityFilter.all,
                      onSelected: () =>
                          controller.setFilter(ActivityFilter.all),
                    ),
                    _FilterChip(
                      key: const Key('filter-income'),
                      label: 'Income',
                      selected: controller.filter == ActivityFilter.income,
                      onSelected: () =>
                          controller.setFilter(ActivityFilter.income),
                    ),
                    _FilterChip(
                      key: const Key('filter-expense'),
                      label: 'Expenses',
                      selected: controller.filter == ActivityFilter.expense,
                      onSelected: () =>
                          controller.setFilter(ActivityFilter.expense),
                    ),
                    _FilterChip(
                      key: const Key('filter-pending'),
                      label: 'Pending',
                      selected: controller.filter == ActivityFilter.pending,
                      onSelected: () =>
                          controller.setFilter(ActivityFilter.pending),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: transactions.isEmpty
                      ? const Center(
                          child: Text('No transactions match this filter.'),
                        )
                      : ListView.builder(
                          key: const Key('activity-list'),
                          itemCount: transactions.length,
                          itemBuilder: (context, index) {
                            return TransactionTile(
                              transaction: transactions[index],
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
    );
  }
}
