import '../model/live_classes_model.dart';

abstract class LiveClassStates {}

class LiveClassInitialState extends LiveClassStates {}

class LiveClassLoadingState extends LiveClassStates {}

class LiveClassSuccessState extends LiveClassStates {
  final List<LiveClass> liveClasses;
  final int selectedIndex;

  LiveClassSuccessState(this.liveClasses, this.selectedIndex);
}

class LiveClassErrorState extends LiveClassStates {
  final String err;
  LiveClassErrorState(this.err);
}
