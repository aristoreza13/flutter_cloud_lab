import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';

class LabStats {
  const LabStats({
    required this.balance,
    required this.income,
    required this.expenses,
    required this.pendingCount,
  });

  final double balance;
  final double income;
  final double expenses;
  final int pendingCount;

  factory LabStats.fromTransactions(List<LabTransaction> transactions) {
    var income = 0.0;
    var expenses = 0.0;
    var pendingCount = 0;

    for (final transaction in transactions) {
      if (transaction.isIncome) {
        income += transaction.amount;
      } else {
        expenses += transaction.amount;
      }
      if (transaction.isPending) {
        pendingCount += 1;
      }
    }

    return LabStats(
      balance: income - expenses,
      income: income,
      expenses: expenses,
      pendingCount: pendingCount,
    );
  }
}
