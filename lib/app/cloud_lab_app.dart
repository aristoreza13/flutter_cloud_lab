import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/app/app_shell.dart';
import 'package:flutter_cloud_lab/app/lab_scope.dart';
import 'package:flutter_cloud_lab/core/theme/app_theme.dart';
import 'package:flutter_cloud_lab/core/theme/theme_controller.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/repositories/lab_repository.dart';

class CloudLabApp extends StatelessWidget {
  const CloudLabApp({
    super.key,
    required this.repository,
    required this.themeController,
    this.clock,
  });

  final LabRepository repository;
  final ThemeController themeController;
  final DateTime Function()? clock;

  @override
  Widget build(BuildContext context) {
    return LabScope(
      repository: repository,
      themeController: themeController,
      clock: clock ?? DateTime.now,
      child: ListenableBuilder(
        listenable: themeController,
        builder: (context, _) {
          return MaterialApp(
            title: 'Cloud Lab',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeController.mode,
            home: const AppShell(),
          );
        },
      ),
    );
  }
}
