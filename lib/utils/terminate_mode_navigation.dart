import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../main.dart';
import 'navigator_key_class.dart';
import 'router/router_name/router_name.dart';

Map<String, dynamic>? pendingNotificationData;
Future<void> tapNotification() async {
  final launchDetails = await flutterLocalNotificationsPlugin
      .getNotificationAppLaunchDetails();

  // If app opened by tapping notification → handle tap
  if (launchDetails!.didNotificationLaunchApp &&
      launchDetails.notificationResponse?.data != null) {
    pendingNotificationData = launchDetails.notificationResponse!.data;
    
  }
}

void handleNotificationTap(Map<String, dynamic> data) {
  final context = GlobalVariables.globalNavigatorKey.currentContext;
  if (context == null) {
    debugPrint('❌ Context null, navigation skipped');
    return;
  }

  final type = data['app_type'];

  debugPrint('➡️ Navigating for type: $type');

  Future.delayed(const Duration(milliseconds: 300), () {
    switch (type) {
      case 'Parent':
        context.push(RoutesName.notifications, extra: {'isFromNoti': true});
        break;

      default:
        context.go(
          RoutesName.dashboard,
          // extra: {'isFromNotification': true}
        );
        break;
    }
  });
}
