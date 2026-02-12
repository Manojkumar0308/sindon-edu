import '../model/auto_login_model.dart';

abstract class AutoLoginStates {}

class AutoLoginInitialState extends AutoLoginStates {}

class AutoLoginLoadingState extends AutoLoginStates {}

class AutoLoginSuccessState extends AutoLoginStates {
  final AutoLoginModel autoLoginModel;

  AutoLoginSuccessState({required this.autoLoginModel});
}

class AutoLoginErrorState extends AutoLoginStates {
  final String err;
  AutoLoginErrorState(this.err);
}
