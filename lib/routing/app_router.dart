import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/authentication/application/customer_controller.dart';
import '../features/authentication/presentation/screens/name_screen.dart';
import '../features/authentication/presentation/screens/phone_screen.dart';
import '../features/authentication/presentation/screens/welcome_screen.dart';
import '../features/cart/presentation/screens/cart_screen.dart';
import '../features/catalog/presentation/screens/categories_screen.dart';
import '../features/catalog/presentation/screens/product_customization_screen.dart';
import '../features/catalog/presentation/screens/products_screen.dart';
import '../features/checkout/presentation/screens/checkout_screen.dart';
import '../features/checkout/presentation/screens/payment_success_screen.dart';
import '../features/customer/presentation/screens/track_order_screen.dart';
import '../features/order/presentation/screens/thank_you_screen.dart';
import '../shared/models/category.dart';
import '../shared/models/product.dart';
import 'page_transitions.dart';
import 'route_paths.dart';

const _protectedPaths = [
  RoutePaths.categories,
  RoutePaths.cart,
  RoutePaths.checkout,
  RoutePaths.checkoutSuccess,
  RoutePaths.thankYou,
];

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RoutePaths.welcome,
    redirect: (context, state) {
      final isProtected = _protectedPaths.any((path) => state.matchedLocation.startsWith(path)) ||
          state.matchedLocation.startsWith('/categories/') ||
          state.matchedLocation.startsWith('/products/');
      final isIdentified = ref.read(isCustomerIdentifiedProvider);
      if (isProtected && !isIdentified) return RoutePaths.welcome;
      return null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.welcome,
        pageBuilder: (context, state) =>
            fadeTransitionPage(key: state.pageKey, child: const WelcomeScreen()),
      ),
      GoRoute(
        path: RoutePaths.phone,
        pageBuilder: (context, state) =>
            slideTransitionPage(key: state.pageKey, child: const PhoneScreen()),
      ),
      GoRoute(
        path: RoutePaths.name,
        pageBuilder: (context, state) =>
            slideTransitionPage(key: state.pageKey, child: const NameScreen()),
      ),
      GoRoute(
        path: RoutePaths.trackOrder,
        pageBuilder: (context, state) =>
            slideTransitionPage(key: state.pageKey, child: const TrackOrderScreen()),
      ),
      GoRoute(
        path: RoutePaths.categories,
        pageBuilder: (context, state) =>
            slideTransitionPage(key: state.pageKey, child: const CategoriesScreen()),
      ),
      GoRoute(
        path: RoutePaths.products,
        pageBuilder: (context, state) {
          final categoryId = state.pathParameters['categoryId']!;
          final category = state.extra is Category ? state.extra as Category : null;
          return slideTransitionPage(
            key: state.pageKey,
            child: ProductsScreen(categoryId: categoryId, category: category),
          );
        },
      ),
      GoRoute(
        path: RoutePaths.customize,
        pageBuilder: (context, state) {
          final productId = state.pathParameters['productId']!;
          final product = state.extra is Product ? state.extra as Product : null;
          return scaleTransitionPage(
            key: state.pageKey,
            child: ProductCustomizationScreen(productId: productId, product: product),
          );
        },
      ),
      GoRoute(
        path: RoutePaths.cart,
        pageBuilder: (context, state) =>
            slideTransitionPage(key: state.pageKey, child: const CartScreen()),
      ),
      GoRoute(
        path: RoutePaths.checkout,
        pageBuilder: (context, state) =>
            slideTransitionPage(key: state.pageKey, child: const CheckoutScreen()),
      ),
      GoRoute(
        path: RoutePaths.checkoutSuccess,
        pageBuilder: (context, state) =>
            scaleTransitionPage(key: state.pageKey, child: const PaymentSuccessScreen()),
      ),
      GoRoute(
        path: RoutePaths.thankYou,
        pageBuilder: (context, state) =>
            fadeTransitionPage(key: state.pageKey, child: const ThankYouScreen()),
      ),
    ],
  );
});
