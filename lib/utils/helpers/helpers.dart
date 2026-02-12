import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class Helper{
  static Future<String?> getDeviceId() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor;
    }
    return null;
  }

  static Future<String?> getFirebaseToken() async {
    try {
      // Request notification permission (iOS)
      await FirebaseMessaging.instance.requestPermission();

      // Get FCM Token
      String? token = await FirebaseMessaging.instance.getToken();

      print("🔥 FCM Token: $token");

      return token;
    } catch (e) {
      print("⚠️ Error getting FCM token: $e");
      return null;
    }
  }
}