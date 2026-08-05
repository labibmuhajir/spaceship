import 'package:flutter/foundation.dart';

class AdHelper {
  static String get appID {
    if (kDebugMode) {
      return "ca-app-pub-3940256099942544~3347511713"; // Test App ID
    }
    return "ca-app-pub-7518178518314415~1415112843"; // ID asli (ca-a)
  }

  static String get chartBannerAdUnitId {
    if (kDebugMode) {
      return "ca-app-pub-3940256099942544/6300978111"; // Test Rewarded ID
    }
    return "ca-app-pub-7518178518314415/8538210386"; // ID asli (ca-b)
  }
}
