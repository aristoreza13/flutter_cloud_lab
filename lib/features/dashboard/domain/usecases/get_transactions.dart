import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/repositories/lab_repository.dart';

class GetTransactions {
  const GetTransactions(this._repository);

  final LabRepository _repository;

  Future<List<LabTransaction>> call() async {
    final transactions = await _repository.getTransactions();
    final sorted = [...transactions]
      ..sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return sorted;
  }
}
