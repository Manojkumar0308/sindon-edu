import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../service/auth_Service.dart';
import 'match_otp_state.dart';

class MatchOtpCubit extends Cubit<MatchOtpStates> {
  MatchOtpCubit() : super(MatchOtpInitialState());
  String bearerToken = '';
  int? parentId;
  String? parentName;
  String? mobileNum;
  Future<void> matchOtpApi({
    required BuildContext context,
    required String phoneNo,
    required String otp,
  }) async {
    final pref = await SharedPreferences.getInstance();
    try {
      emit(MatchOtpLoadingState());
      final response = await AuthService.matchOtp(
        context: context,
        phoneNo: phoneNo,
        otp: otp,
      );
      if (response != null && response.status == true) {
        bearerToken = response.data?.token ?? 'N/A';
        parentId =
            response.data?.user?.parentDevices?.first.parentUserId ?? null;
        parentName = response.data?.user?.name ?? 'N/A';
        mobileNum = response.data?.user?.mobile ?? 'N/A';
        pref.setString('mobile', mobileNum ?? '');
        pref.setString('token', bearerToken);

        emit(MatchOtpSuccessState(response));
      } else {
        emit(MatchOtpErrorState(response?.message ?? "Something went wrong"));
      }
    } catch (e) {
      emit(MatchOtpErrorState(e.toString()));
    }
  }

  void updateBearerToken(String token) {
    bearerToken = token;
    debugPrint('Bearer token updated: $bearerToken');
  }

  void updateParentId(int id) {
    parentId = id;
    debugPrint('Parent ID updated: $parentId');
  }

  void updateParentName(String name) {
    parentName = name;
    debugPrint('Parent Name updated: $name');
  }

  void updateMobile(String mobile) {
    mobileNum = mobile;
    debugPrint('Parent Mobile updated: $mobileNum');
  }
}
