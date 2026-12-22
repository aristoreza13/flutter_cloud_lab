import 'package:flutter_cloud_lab/features/dashboard/domain/entities/dashboard_snapshot.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_stats.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/repositories/lab_repository.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/usecases/get_transactions.dart';

class GetDashboardSnapshot {
  GetDashboardSnapshot(LabRepository repository)
    : _repository = repository,
      _getTransactions = GetTransactions(repository);

  final LabRepository _repository;
  final GetTransactions _getTransactions;

  Future<DashboardSnapshot> call({int recentLimit = 5}) async {
    final transactions = await _getTransactions();
    return DashboardSnapshot(
      userName: _repository.userName,
      stats: LabStats.fromTransactions(transactions),
      recentTransactions: transactions
          .take(recentLimit)
          .toList(growable: false),
    );
  }
}
