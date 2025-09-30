import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:market/core/bloc/shop_bloc.dart';
import 'package:market/presentation/navigation/app_navigator.dart';
import 'package:market/presentation/navigation/app_routes.dart';
import 'package:market/presentation/pages/mini_browser/bloc/browser_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ServiceLocator {
  final getIt = GetIt.instance;

  void setupGetIt() {
    //Navigation
    if (!getIt.isRegistered<AppNavigator>()) {
      getIt.registerSingleton<AppNavigator>(
        AppNavigator(
          router: GoRouter(
            initialLocation: AppRoutes.catalogPage,
            routes: appRoutes,
          ),
        ),
      );
    }

//WebServices
    getIt.registerLazySingleton(() => WebViewController());

//BloC
    getIt
      ..registerFactory<ShopBloc>(() => ShopBloc())
      ..registerFactory<BrowserBloc>(() => BrowserBloc(getIt<WebViewController>()));
  }
}
