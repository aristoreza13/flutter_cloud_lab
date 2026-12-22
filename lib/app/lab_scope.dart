import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/core/theme/theme_controller.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/repositories/lab_repository.dart';

class LabScope extends InheritedWidget {
  const LabScope({
    super.key,
    required this.repository,
    required this.themeController,
    required this.clock,
    required super.child,
  });

  final LabRepository repository;
  final ThemeController themeController;
  final DateTime Function() clock;

  static LabScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LabScope>();
    assert(scope != null, 'LabScope was not found in the widget tree.');
    return scope!;
  }

  @override
  bool updateShouldNotify(LabScope oldWidget) {
    return repository != oldWidget.repository ||
        themeController != oldWidget.themeController ||
        clock != oldWidget.clock;
  }
}
