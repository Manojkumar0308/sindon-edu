abstract class AddWardStates {}

class AddWardInitialState extends AddWardStates{}
class AddWardLoadingState extends AddWardStates{}
class AddWardSuccessState extends AddWardStates{}
class AddWardErrorState extends AddWardStates{
  final String err;
  AddWardErrorState(this.err);
}