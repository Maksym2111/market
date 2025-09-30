import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:market/presentation/pages/home/widgets/app_navigation_bar.dart';

class HomePage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const HomePage({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppNavigationBar(
        onTap: (int index) {
          navigationShell.goBranch(index, initialLocation: true);
        },
        navigationShell: navigationShell,
      ),
      body: navigationShell,
    );
  }
}
