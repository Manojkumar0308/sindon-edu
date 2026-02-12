import '../model/send_otp_model.dart';

abstract class SendOtpStates {}
class SendOtpInitialState extends SendOtpStates{}
class SendOtpLoadingState extends SendOtpStates{}
class SendOtpSuccessState extends SendOtpStates{
  final SendOtpModel sendOtpModel;
  SendOtpSuccessState(this.sendOtpModel);
}
class SendOtpErrorState extends SendOtpStates{
  final String err;
  SendOtpErrorState(this.err);

}