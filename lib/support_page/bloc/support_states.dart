import '../model/support_model.dart';

abstract class SupportStates {}
class SupportInitialState extends SupportStates {}
class SupportLoadingState extends SupportStates {}
class SupportSuccessState extends SupportStates {
  final SupportModel supportModel;

  SupportSuccessState(this.supportModel);
}
class SupportErrorState extends SupportStates {
  final String err;
  SupportErrorState(this.err);
}


