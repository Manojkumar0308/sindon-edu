import '../model/about_us_model.dart';

abstract class AboutUsState{}

class AboutUsInitialState extends AboutUsState{}
class AboutUsLoadingState extends AboutUsState{}
class AboutUsSuccessState extends AboutUsState{
  final ContentResponseModel contentResponseModel;
  AboutUsSuccessState( this.contentResponseModel);
}
class AboutUsErrorState extends AboutUsState{
  final String err;
  AboutUsErrorState(this.err);
}
