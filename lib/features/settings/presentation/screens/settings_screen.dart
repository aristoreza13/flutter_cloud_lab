import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/app/lab_scope.dart';
import 'package:flutter_cloud_lab/shared/widgets/responsive_page.dart';
import 'package:flutter_cloud_lab/shared/widgets/section_header.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = LabScope.of(context).themeController;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: themeController,
        builder: (context, _) {
          return ResponsivePage(
            child: ListView(
              children: [
                const SectionHeader(title: 'Appearance'),
                const SizedBox(height: 12),
                Card(
                  child: Column(
                    children: [
                      _ThemeOption(
                        key: const Key('theme-system'),
                        title: 'System',
                        subtitle: 'Match the device setting',
                        icon: Icons.brightness_auto_outlined,
                        selected: themeController.mode == ThemeMode.system,
                        onTap: () => themeController.setMode(ThemeMode.system),
                      ),
                      const Divider(height: 1),
                      _ThemeOption(
                        key: const Key('theme-light'),
                        title: 'Light',
                        subtitle: 'Always use the light theme',
                        icon: Icons.light_mode_outlined,
                        selected: themeController.mode == ThemeMode.light,
                        onTap: () => themeController.setMode(ThemeMode.light),
                      ),
                      const Divider(height: 1),
                      _ThemeOption(
                        key: const Key('theme-dark'),
                        title: 'Dark',
                        subtitle: 'Always use the dark theme',
                        icon: Icons.dark_mode_outlined,
                        selected: themeController.mode == ThemeMode.dark,
                        onTap: () => themeController.setMode(ThemeMode.dark),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const SectionHeader(title: 'About'),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.science_outlined,
                      color: colorScheme.primary,
                    ),
                    title: const Text('Cloud Lab'),
                    subtitle: const Text(
                      'A Material 3 workspace for lab activity, balances, and preferences.',
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: selected ? const Icon(Icons.check_circle_rounded) : null,
      selected: selected,
      onTap: onTap,
    );
  }
}
