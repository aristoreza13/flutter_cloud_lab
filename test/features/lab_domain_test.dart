import 'package:flutter_cloud_lab/features/activity/domain/activity_filter.dart';
import 'package:flutter_cloud_lab/features/activity/presentation/controllers/activity_controller.dart';
import 'package:flutter_cloud_lab/features/dashboard/data/datasources/lab_local_data_source.dart';
import 'package:flutter_cloud_lab/features/dashboard/data/repositories/lab_repository_impl.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_stats.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/usecases/get_dashboard_snapshot.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/usecases/get_transactions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late LabRepositoryImpl repository;

  setUp(() {
    repository = const LabRepositoryImpl(dataSource: LabLocalDataSource());
  });

  test('repository returns sample lab transactions', () async {
    final transactions = await repository.getTransactions();

    expect(repository.userName, 'Alex');
    expect(transactions, hasLength(8));
    expect(transactions.first.title, 'Cloud storage renewal');
  });

  test('stats are computed from income, expenses, and pending items', () async {
    final transactions = await GetTransactions(repository)();
    final stats = LabStats.fromTransactions(transactions);

    expect(stats.income, 3470);
    expect(stats.expenses, closeTo(193.89, 0.001));
    expect(stats.balance, closeTo(3276.11, 0.001));
    expect(stats.pendingCount, 2);
  });

  test('dashboard snapshot keeps the five most recent transactions', () async {
    final snapshot = await GetDashboardSnapshot(repository)();

    expect(snapshot.userName, 'Alex');
    expect(snapshot.recentTransactions, hasLength(5));
    expect(snapshot.recentTransactions.first.id, 'txn-001');
  });

  test('activity controller filters income and pending transactions', () async {
    final controller = ActivityController(
      getTransactions: GetTransactions(repository),
    );
    await controller.load();

    expect(controller.visibleTransactions, hasLength(8));

    controller.setFilter(ActivityFilter.income);
    expect(controller.visibleTransactions, hasLength(3));
    expect(
      controller.visibleTransactions.every((item) => item.isIncome),
      isTrue,
    );

    controller.setFilter(ActivityFilter.pending);
    expect(controller.visibleTransactions, hasLength(2));
    expect(
      controller.visibleTransactions.every((item) => item.isPending),
      isTrue,
    );
  });
}
