/// Central place for animation/timing durations so every screen transition
/// and micro-interaction stays consistent.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration normal = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 480);
  static const Duration pageTransition = Duration(milliseconds: 380);
  static const Duration paymentProcessing = Duration(seconds: 3);
}
