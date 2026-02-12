import '../model/send_otp_model.dart';

abstract class ResendOtpStates {}

class ResendOtpInitialState extends ResendOtpStates {}

class ResendOtpLoadingState extends ResendOtpStates {}

class ResendOtpSuccessState extends ResendOtpStates {
  final SendOtpModel sendOtpModel;
  ResendOtpSuccessState(this.sendOtpModel);
}

class ResendOtpErrorState extends ResendOtpStates {
  final String err;
  ResendOtpErrorState(this.err);
}
