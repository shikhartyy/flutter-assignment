import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/products/presentation/pages/product_detail_page.dart';
import '../features/products/presentation/pages/product_list_page.dart';
import '../features/wishlist/presentation/pages/wishlist_page.dart';

/// Central GoRouter configuration.
///
/// Routes:
///  - `/`               → product list (home)
///  - `/product/:id`    → product detail
///  - `/wishlist`       → saved products
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'products',
        builder: (context, state) => const ProductListPage(),
      ),
      GoRoute(
        path: '/product/:id',
        name: 'product-detail',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          if (id == null) {
            return const Scaffold(
              body: Center(child: Text('Invalid product id')),
            );
          }
          return ProductDetailPage(productId: id);
        },
      ),
      GoRoute(
        path: '/wishlist',
        name: 'wishlist',
        builder: (context, state) => const WishlistPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Not found')),
      body: Center(child: Text('No route for ${state.uri}')),
    ),
  );
}
