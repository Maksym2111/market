import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:market/data/models/pruduct.dart';
import 'package:market/presentation/pages/basket/basket_page.dart';
import 'package:market/presentation/pages/catalog/catalog_page.dart';
import 'package:market/presentation/pages/catalog/product_detail_page.dart';
import 'package:market/presentation/pages/favorite/favorite_page.dart';
import 'package:market/presentation/pages/home/home_page.dart';
import 'package:market/presentation/pages/mini_browser/mini_browser_page.dart';
import 'package:market/presentation/pages/settings/settings_page.dart';
import 'app_routes.dart';

final appRoutes = [
  StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) => HomePage(navigationShell: navigationShell),
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.catalogPage,
            builder: (context, state) => CatalogPage(),
            routes: [
              GoRoute(
                path: AppRoutes.productDetailPage,
                builder: (context, state) {
                  final product = state.extra as Product;
                  return ProductDetailPage(product: product);
                },
              ),
            ],
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.favoritePage,
            builder: (context, state) => FavoritePage(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.basketPage,
            builder: (context, state) => BasketPage(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.settingsPage,
            builder: (context, state) => SettingsPage(),
            routes: [
              GoRoute(
                path: AppRoutes.miniBrowserPage,
                name: AppRoutes.miniBrowserPage,
                builder: (context, state) {
                  return MiniBrowserPage();
                },
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];

class AppNavigator {
  final GoRouter router;
  AppNavigator({required this.router});
  static final rootNavigationKey = GlobalKey<NavigatorState>();
}
