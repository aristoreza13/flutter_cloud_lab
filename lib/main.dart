import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/app/cloud_lab_app.dart';
import 'package:flutter_cloud_lab/core/theme/theme_controller.dart';
import 'package:flutter_cloud_lab/features/dashboard/data/datasources/lab_local_data_source.dart';
import 'package:flutter_cloud_lab/features/dashboard/data/repositories/lab_repository_impl.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final repository = LabRepositoryImpl(dataSource: const LabLocalDataSource());
  final themeController = ThemeController();

  runApp(CloudLabApp(repository: repository, themeController: themeController));
}
