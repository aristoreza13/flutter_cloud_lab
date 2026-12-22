import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';

abstract class LabRepository {
  String get userName;

  Future<List<LabTransaction>> getTransactions();
}
