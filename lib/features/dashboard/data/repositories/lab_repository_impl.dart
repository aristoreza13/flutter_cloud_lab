import 'package:flutter_cloud_lab/features/dashboard/data/datasources/lab_local_data_source.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/repositories/lab_repository.dart';

class LabRepositoryImpl implements LabRepository {
  const LabRepositoryImpl({required this.dataSource});

  final LabLocalDataSource dataSource;

  @override
  String get userName => dataSource.userName;

  @override
  Future<List<LabTransaction>> getTransactions() async {
    return dataSource
        .fetchTransactions()
        .map((model) => model.toEntity())
        .toList(growable: false);
  }
}
