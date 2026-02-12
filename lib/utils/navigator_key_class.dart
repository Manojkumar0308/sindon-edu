import 'package:flutter/material.dart';

class GlobalVariables {
  /// App level scaffold key (navigation ke liye)
  static final GlobalKey<NavigatorState> globalNavigatorKey =
      GlobalKey<NavigatorState>();

  static final GlobalKey<ScaffoldMessengerState> globalScaffoldKey =
      GlobalKey<ScaffoldMessengerState>();

  /// Current screen tracking (optional)
  static bool isChatScreen = false;
  static String? currentChatUserId;
}
