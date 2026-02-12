

abstract class LogOutStates {}

class LogOutInitialState extends LogOutStates {}

class LogOutLoadingState extends LogOutStates {}

class LogOutSuccessState extends LogOutStates {
  final Map<String,dynamic> logOutModel;

  LogOutSuccessState({required this.logOutModel});
}

class LogOutErrorState extends LogOutStates {
  final String err;
  LogOutErrorState(this.err);
}
