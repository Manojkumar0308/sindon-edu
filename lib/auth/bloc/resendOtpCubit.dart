import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../service/auth_service.dart';
import 'resend_otp_states.dart';

class ResendOtpCubit extends Cubit<ResendOtpStates> {
  ResendOtpCubit() : super(ResendOtpInitialState());
  Future<void> resendOtpApi({
    required BuildContext context,
    required String phoneNo,
  }) async {
    try {
      emit(ResendOtpLoadingState());
      final response = await AuthService.resendOtp(
        context: context,
        phoneNo: phoneNo,
      );
      if (response != null && response.status == true) {
        emit(ResendOtpSuccessState(response));
      } else if (response?.status == false && response?.statusCode == 422) {
        emit(
          ResendOtpErrorState(
            response?.errors["mobile"][0] ?? "Something went wrong",
          ),
        );
      }
    } catch (e) {
      emit(ResendOtpErrorState(e.toString()));
    }
  }
}
