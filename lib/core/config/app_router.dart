import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:test_shop/features/cart/presentation/pages/cart_page.dart';
import 'package:test_shop/features/catalog/presentation/pages/product_details_page.dart';
import 'package:test_shop/features/catalog/presentation/pages/product_list_page.dart';
import 'package:test_shop/features/favorites/presentation/pages/favorites_page.dart';
import 'package:test_shop/features/settings/presentation/pages/settings_page.dart';
import 'package:test_shop/features/web_browser/presentation/pages/web_browser_page.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const ProductListPage(),
        routes: [
          GoRoute(
            path: 'product/:id',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['id']!);
              return ProductDetailsPage(productId: id);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/browser',
        builder: (context, state) => const WebBrowserPage(),
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesPage(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
