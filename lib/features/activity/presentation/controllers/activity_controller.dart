import 'package:flutter/foundation.dart';
import 'package:flutter_cloud_lab/features/activity/domain/activity_filter.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/usecases/get_transactions.dart';

class ActivityController extends ChangeNotifier {
  ActivityController({required this._getTransactions});

  final GetTransactions _getTransactions;

  List<LabTransaction> _transactions = const [];
  ActivityFilter filter = ActivityFilter.all;
  bool isLoading = false;
  String? errorMessage;

  List<LabTransaction> get visibleTransactions {
    switch (filter) {
      case ActivityFilter.all:
        return _transactions;
      case ActivityFilter.income:
        return _transactions.where((item) => item.isIncome).toList();
      case ActivityFilter.expense:
        return _transactions.where((item) => !item.isIncome).toList();
      case ActivityFilter.pending:
        return _transactions.where((item) => item.isPending).toList();
    }
  }

  Future<void> load() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      _transactions = await _getTransactions();
    } catch (_) {
      errorMessage = 'Unable to load activity.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void setFilter(ActivityFilter value) {
    if (filter == value) {
      return;
    }
    filter = value;
    notifyListeners();
  }
}
