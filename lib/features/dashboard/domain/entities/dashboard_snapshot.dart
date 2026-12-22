import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_stats.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';

class DashboardSnapshot {
  const DashboardSnapshot({
    required this.userName,
    required this.stats,
    required this.recentTransactions,
  });

  final String userName;
  final LabStats stats;
  final List<LabTransaction> recentTransactions;
}
