import 'package:flutter/services.dart';

class FeedbackHelper {
  FeedbackHelper._();

  static void onTapCount() {
    HapticFeedback.mediumImpact();
    SystemSound.play(SystemSoundType.click);
  }

  static void onBatchComplete() {
    HapticFeedback.heavyImpact();
  }

  static void onAlreadyFull() {
    HapticFeedback.selectionClick();
  }
}