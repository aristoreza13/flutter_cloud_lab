import 'package:flutter_cloud_lab/features/dashboard/data/models/transaction_model.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';

class LabLocalDataSource {
  const LabLocalDataSource();

  String get userName => 'Alex';

  List<TransactionModel> fetchTransactions() {
    return [
      TransactionModel(
        id: 'txn-001',
        title: 'Cloud storage renewal',
        category: 'Infrastructure',
        amount: 12.99,
        occurredAt: DateTime(2026, 12, 22, 9, 15),
        type: TransactionType.expense,
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn-002',
        title: 'Lab grant deposit',
        category: 'Funding',
        amount: 2400,
        occurredAt: DateTime(2026, 12, 21, 14, 2),
        type: TransactionType.income,
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn-003',
        title: 'Simulator credits',
        category: 'Tools',
        amount: 48,
        occurredAt: DateTime(2026, 12, 21, 11, 40),
        type: TransactionType.expense,
        status: TransactionStatus.pending,
      ),
      TransactionModel(
        id: 'txn-004',
        title: 'Device farm usage',
        category: 'Testing',
        amount: 86.5,
        occurredAt: DateTime(2026, 12, 20, 18, 5),
        type: TransactionType.expense,
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn-005',
        title: 'Workshop ticket sales',
        category: 'Events',
        amount: 320,
        occurredAt: DateTime(2026, 12, 19, 16, 22),
        type: TransactionType.income,
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn-006',
        title: 'Observability add-on',
        category: 'Monitoring',
        amount: 29,
        occurredAt: DateTime(2026, 12, 18, 8, 10),
        type: TransactionType.expense,
        status: TransactionStatus.pending,
      ),
      TransactionModel(
        id: 'txn-007',
        title: 'API gateway overage',
        category: 'Infrastructure',
        amount: 17.4,
        occurredAt: DateTime(2026, 12, 17, 20, 48),
        type: TransactionType.expense,
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn-008',
        title: 'Partner integration payout',
        category: 'Funding',
        amount: 750,
        occurredAt: DateTime(2026, 12, 16, 10, 0),
        type: TransactionType.income,
        status: TransactionStatus.completed,
      ),
    ];
  }
}
