enum TransactionType { income, expense }

enum TransactionStatus { completed, pending }

class LabTransaction {
  const LabTransaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.occurredAt,
    required this.type,
    required this.status,
  });

  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime occurredAt;
  final TransactionType type;
  final TransactionStatus status;

  bool get isIncome => type == TransactionType.income;

  bool get isPending => status == TransactionStatus.pending;

  double get signedAmount => isIncome ? amount : -amount;
}
