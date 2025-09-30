import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:market/domain/enums/theme_type.dart';
import 'package:market/presentation/navigation/app_routes.dart';
import 'package:market/presentation/pages/settings/widgets/custom_switch.dart';
import 'package:market/presentation/theme/provider/theme_notifier.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = context.watch<ThemeNotifier>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomSwitch(
              titles: [
                'Dark',
                'Light',
                'System',
              ],
              values: ThemeType.values,
              initialValue: themeNotifier.currentTheme,
              onChanged: (value) {
                if (value is ThemeType) {
                  themeNotifier.setTheme(value);
                }
              },
            ),
            SizedBox(height: 100),
            ElevatedButton(
              onPressed: () {
                context.goNamed(AppRoutes.miniBrowserPage);
              },
              child: Text('Open Browser'),
            ),
          ],
        ),
      ),
    );
  }
}
