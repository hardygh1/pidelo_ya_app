/// Central catalog of route paths, so screens never hardcode a route
/// string inline.
abstract final class RoutePaths {
  static const welcome = '/welcome';
  static const phone = '/phone';
  static const name = '/name';
  static const trackOrder = '/track-order';

  static const categories = '/categories';
  static const products = '/categories/:categoryId/products';
  static const customize = '/products/:productId/customize';

  static const cart = '/cart';

  static const checkout = '/checkout';
  static const checkoutSuccess = '/checkout/success';

  static const thankYou = '/thank-you';

  static String productsPath(String categoryId) => '/categories/$categoryId/products';

  static String customizePath(String productId) => '/products/$productId/customize';
}
