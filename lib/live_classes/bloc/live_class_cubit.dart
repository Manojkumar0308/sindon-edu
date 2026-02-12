import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/live_classes_model.dart';
import 'live_classes_service.dart';
import 'live_classes_states.dart';

class LiveClassCubit extends Cubit<LiveClassStates> {
  LiveClassCubit() : super(LiveClassInitialState());
  int _selectedIndex = 0;

  List<LiveClass> liveClass = [];
  Future<void> fetchLiveClass({
    required BuildContext context,
    required int? classId,
    required int? sectionId,
  }) async {
    try {
      emit(LiveClassLoadingState());
      final response = await LiveClassServices.getLiveClass(
        context: context,
        classId: classId,
        sectionId: sectionId,
      );
      if (response != null &&
          response.status == true &&
          response.data != null) {
        liveClass = response.data!.liveClasses ?? [];
        emit(LiveClassSuccessState(liveClass, _selectedIndex));
      } else {
        emit(LiveClassErrorState(response?.message ?? 'Something went wrong'));
      }
    } catch (e) {
      emit(LiveClassErrorState(e.toString()));
    }
  }
}
