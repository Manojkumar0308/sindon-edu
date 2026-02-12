import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sindon_edu_app/auth/model/match_otp.dart';

import '../../utils/api_endpoints.dart';
import '../../utils/dio_Service/dio_service.dart';
import '../../utils/helpers/helpers.dart';
import '../bloc/match_otp_cubit.dart';
import '../model/auto_login_model.dart';
import '../model/send_otp_model.dart';

class AuthService {
  static Future<SendOtpModel?> sendOtp({
    required BuildContext context,
    required String phoneNo,
  }) async {
    try {
      final deviceId = await Helper.getDeviceId();
      final fcmToken = await Helper.getFirebaseToken();
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.sendOtp;

      final body = {
        "mobile": phoneNo,
        "device_id": deviceId,
        "fcm_token": fcmToken,
      };

      final response = await api.post(url, context, body: body);
      return SendOtpModel.fromJson(response);
    } catch (e) {
      print(e);
      return null;
    }
  }

  //Auto Login....

  static Future<AutoLoginModel?> autologin({
    required BuildContext context,

    required String mobile,
  }) async {
    try {
      final pref = await SharedPreferences.getInstance();
      final deviceId = await Helper.getDeviceId();
      final fcmToken = await Helper.getFirebaseToken();
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.autoLogin;
      // final token = context.read<MatchOtpCubit>().bearerToken;
      // final token = pref.getString('token');
      // final headers = {"Authorization": "Bearer $token"};
      final body = {
        "mobile": mobile,
        "device_id": deviceId,
        "fcm_token": fcmToken,
      };

      final response = await api.post(
        url,
        context,
        body: body,
        // headers: headers,
      );
print('autoLogin response $response');
      return AutoLoginModel.fromJson(response);
    } catch (e) {
      print('exception in autoLogin ----> $e');
      return null;
    }
  }

  //Match otp.....

  static Future<MatchOtpModel?> matchOtp({
    required BuildContext context,
    required String phoneNo,
    required String otp,
  }) async {
    try {
      ApiServiceDio api = ApiServiceDio();
      final deviceId = await Helper.getDeviceId();

      final url = ApiEndpoints.baseUrl + ApiEndpoints.verifyOtp;
      final body = {"mobile": phoneNo, "otp": otp, "device_id": deviceId};

      final response = await api.post(url, context, body: body);
      return MatchOtpModel.fromJson(response);
    } catch (e) {
      print('error in match otp $e');
      return null;
    }
  }

  //resend otp
  static Future<SendOtpModel?> resendOtp({
    required BuildContext context,
    required String phoneNo,
  }) async {
    try {
      final deviceId = await Helper.getDeviceId();
      final fcmToken = await Helper.getFirebaseToken();
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.resendOtp;

      final body = {
        "mobile": phoneNo,
        "device_id": deviceId,
        "fcm_token": fcmToken,
      };

      final response = await api.post(url, context, body: body);
      return SendOtpModel.fromJson(response);
    } catch (e) {
      print(e);
      return null;
    }
  }

  //Logout
  static Future<Map<String, dynamic>?> logOut({
    required BuildContext context,
  }) async {
    try {
      final pref = await SharedPreferences.getInstance();

      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.logout;

      final savedToken = pref.getString('token');
      final token = context.read<MatchOtpCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};

      final response = await api.post(url, context, headers: headers);

      return response;
    } catch (e) {
      print('exception in logout ----> $e');
      return null;
    }
  }
}
