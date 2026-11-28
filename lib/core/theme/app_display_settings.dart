import 'package:flutter/foundation.dart';

class AppDisplaySettings {
  static final ValueNotifier<bool> nightLightNotifier = ValueNotifier<bool>(
    false,
  );
  static final ValueNotifier<double> brightnessNotifier = ValueNotifier<double>(
    0.55,
  );

  static bool get isNightLightEnabled => nightLightNotifier.value;

  static void setNightLight(bool enabled) {
    nightLightNotifier.value = enabled;
  }

  static double get brightness => brightnessNotifier.value;

  static void setBrightness(double value) {
    brightnessNotifier.value = value.clamp(0.0, 1.0);
  }
}
