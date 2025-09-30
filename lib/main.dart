import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:market/core/bloc/shop_bloc.dart';
import 'package:market/core/seveice_locator/service_locator.dart';
import 'package:market/presentation/navigation/app_navigator.dart';
import 'package:market/presentation/theme/app_theme.dart';
import 'package:market/presentation/theme/provider/theme_notifier.dart';
import 'package:provider/provider.dart';

void main() {
  ServiceLocator().setupGetIt();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = context.watch<ThemeNotifier>();
    final bloc = ServiceLocator().getIt<ShopBloc>();
    return BlocProvider(
      create: (context) => bloc,
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeNotifier.currentTheme.themeMode,
        routerConfig: GetIt.instance<AppNavigator>().router,
      ),
    );
  }
}
