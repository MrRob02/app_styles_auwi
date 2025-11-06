import 'package:flutter/services.dart';

class FeedbackHelper {
  /// Vibrates the device [quantity] times
  /// with a default delay of 200 milliseconds
  /// between each vibration.
  static Future vibrate(
      [int quantity = 1,
      Duration delay = const Duration(milliseconds: 200)]) async {
    for (var i = 0; i < quantity; i++) {
      await HapticFeedback.vibrate();
      await HapticFeedback.vibrate();
      await Future.delayed(delay);
    }
  }

  static Future longVibrate() async {
    for (var i = 0; i < 3; i++) {
      await HapticFeedback.vibrate();
    }
  }
}
