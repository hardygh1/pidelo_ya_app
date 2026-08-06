import 'dart:math';

/// Generates client-side identifiers. Kept as a plain service (no external
/// uuid dependency) since kiosk-generated ids only need to be unique for
/// the lifetime of a session; a backend will assign its own canonical ids.
abstract final class IdGenerator {
  static final Random _random = Random();
  static int _counter = 0;

  /// A unique string id, e.g. `cart_item_1699999999999_482_7`. Combines a
  /// timestamp, a random suffix, and a monotonic counter so ids never
  /// collide even across calls made within the same microsecond.
  static String next(String prefix) {
    final timestamp = DateTime.now().microsecondsSinceEpoch;
    final suffix = _random.nextInt(1000);
    final sequence = _counter++;
    return '${prefix}_${timestamp}_${suffix}_$sequence';
  }

  /// A 3-digit, kiosk-style order number (e.g. `125`), matching the
  /// prototype's `#125` example.
  static int nextOrderNumber() => 100 + _random.nextInt(900);
}
