import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// HELPER CLASS PART (Global functions - No context required)

class UDeviceHelper {
  UDeviceHelper._(); // Private constructor to prevent object instantiation

  // Change the top status bar background color
  static Future<void> setStatusBarColor(Color color) async {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: color),                                     // Use: UDeviceHelper.setStatusBarColor(Colors.blue);
    );
  }

  // Toggle immersive fullscreen mode (Hide/Show status bar and navigation bar)
  static void setFullScreen(bool enable) {
    SystemChrome.setEnabledSystemUIMode(
      enable ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge,                 // Use: UDeviceHelper.setFullScreen(true);
    );
  }

  // Get standard Flutter bottom navigation bar height (56.0 dp)
  static double getBottomNavigationBarHeight() {
    return kBottomNavigationBarHeight;                                                 // Use: double barHeight = UDeviceHelper.getBottomNavigationBarHeight();
  }

  // Get standard Flutter app bar / toolbar height (56.0 dp)
  static double getAppBarHeight() {
    return kToolbarHeight;                                                             // Use: double appBarH = UDeviceHelper.getAppBarHeight();
  }
}
