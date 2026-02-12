import '../model/match_otp.dart';

abstract class MatchOtpStates {}
class MatchOtpInitialState extends MatchOtpStates{}
class MatchOtpLoadingState extends MatchOtpStates{}
class MatchOtpSuccessState extends MatchOtpStates{
  final MatchOtpModel matchOtpModel;
  MatchOtpSuccessState(this.matchOtpModel);
}
class MatchOtpErrorState extends MatchOtpStates{
  final String err;
  MatchOtpErrorState(this.err);

}