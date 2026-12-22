import 'package:flutter/foundation.dart';
import 'package:flutter_cloud_lab/core/utils/greeting.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/dashboard_snapshot.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/usecases/get_dashboard_snapshot.dart';

class DashboardController extends ChangeNotifier {
  DashboardController({
    required this._getDashboardSnapshot,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final GetDashboardSnapshot _getDashboardSnapshot;
  final DateTime Function() _clock;

  DashboardSnapshot? snapshot;
  String greeting = '';
  bool isLoading = false;
  String? errorMessage;

  Future<void> load() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      snapshot = await _getDashboardSnapshot();
      greeting = greetingFor(_clock());
    } catch (_) {
      errorMessage = 'Unable to load the dashboard.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
