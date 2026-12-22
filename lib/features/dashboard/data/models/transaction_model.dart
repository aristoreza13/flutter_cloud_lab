import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';

class TransactionModel {
  const TransactionModel({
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

  LabTransaction toEntity() {
    return LabTransaction(
      id: id,
      title: title,
      category: category,
      amount: amount,
      occurredAt: occurredAt,
      type: type,
      status: status,
    );
  }
}
