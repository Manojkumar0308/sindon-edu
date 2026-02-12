import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sindon_edu_app/auth/service/auth_Service.dart';

import '../model/auto_login_model.dart';
import 'auto_login_state.dart';
import 'match_otp_cubit.dart';

class AutoLoginCubit extends Cubit<AutoLoginStates> {
  AutoLoginCubit() : super(AutoLoginInitialState());

  Future<void> autoLogin({required BuildContext context}) async {
    try {
      emit(AutoLoginLoadingState());

      final pref = await SharedPreferences.getInstance();
      final mobile = pref.getString('mobile');

      final response = await AuthService.autologin(
        context: context,
        mobile: mobile ?? '0000000000',
      );
      print('cubit auto login $response');
      if (response != null && response.status == true) {
        if (response.data != null) {
          final result = response.data;
          if (result?.token != null || result!.token!.isNotEmpty) {
            final token = result?.token;
            await pref.setString('token', token.toString());
            context.read<MatchOtpCubit>().updateBearerToken(token.toString());
          }
          if (result?.user != null) {
            final user = result?.user;
            // final parentName = user?.name;
            final mobile = user?.mobile;
            final parentDevice = user?.parentDevices;

            context.read<MatchOtpCubit>().updateMobile(mobile ?? 'N/A');
            final parentId = (parentDevice != null && parentDevice.isNotEmpty)
                ? parentDevice.first.parentUserId
                : null;
            context.read<MatchOtpCubit>().updateParentId(parentId ?? 0);
          } else {
            debugPrint('result is null in autologin');
          }
        }
        emit(AutoLoginSuccessState(autoLoginModel: response));
      } else {
        emit(AutoLoginErrorState(response?.message ?? 'Something went wrong'));
      }
    } catch (e) {
      emit(AutoLoginErrorState(e.toString()));
    }
  }
}
