import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/core/layout/breakpoints.dart';
import 'package:flutter_cloud_lab/core/utils/currency_formatter.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_stats.dart';
import 'package:flutter_cloud_lab/features/dashboard/presentation/widgets/stat_card.dart';

class StatsGrid extends StatelessWidget {
  const StatsGrid({super.key, required this.stats});

  final LabStats stats;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= Breakpoints.compact ? 4 : 2;
        final cards = [
          StatCard(
            key: const Key('stat-balance'),
            label: 'Balance',
            value: formatUsd(stats.balance),
            icon: Icons.account_balance_wallet_outlined,
            accent: colorScheme.primary,
          ),
          StatCard(
            key: const Key('stat-income'),
            label: 'Income',
            value: formatUsd(stats.income),
            icon: Icons.south_west_rounded,
            accent: const Color(0xFF15803D),
          ),
          StatCard(
            key: const Key('stat-expenses'),
            label: 'Expenses',
            value: formatUsd(stats.expenses),
            icon: Icons.north_east_rounded,
            accent: const Color(0xFFB45309),
          ),
          StatCard(
            key: const Key('stat-pending'),
            label: 'Pending',
            value: '${stats.pendingCount}',
            icon: Icons.hourglass_top_rounded,
            accent: colorScheme.tertiary,
          ),
        ];

        return GridView.count(
          key: const Key('stats-grid'),
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: columns == 4 ? 1.25 : 1.35,
          children: cards,
        );
      },
    );
  }
}
