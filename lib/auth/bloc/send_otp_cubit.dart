import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../service/auth_Service.dart';
import 'send_otp_state.dart';

class SendOtpCubit extends Cubit<SendOtpStates> {
  SendOtpCubit() : super(SendOtpInitialState());

  Future<void> sendOtpApi({
    required BuildContext context,
    required String phoneNo,
  }) async {
    try {
      emit(SendOtpLoadingState());
      final response = await AuthService.sendOtp(
        context: context,
        phoneNo: phoneNo,
      );
      if (response == null) {
        emit(SendOtpErrorState("Server not responding. Please try again"));
        return;
      }
      if (response != null && response.status == true) {
        emit(SendOtpSuccessState(response));
      } else if (response.status == false && response.statusCode == 422) {
        emit(
          SendOtpErrorState(
            response.errors["mobile"][0] ?? "Something went wrong",
          ),
        );
      }
    } catch (e) {
      emit(SendOtpErrorState(e.toString()));
    }
  }
}
