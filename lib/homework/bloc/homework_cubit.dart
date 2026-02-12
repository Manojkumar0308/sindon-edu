import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/homework_model.dart';
import 'homework_services.dart';
import 'homework_states.dart';

class HomeworkCubit extends Cubit<HomeworkStates> {
  HomeworkCubit() : super(HomeworkInitialState());
int _selectedIndex = 0;
List<Homework> homeworks = [];



  //api call
Future<void> fetchHomework({required BuildContext context,required int? classId, required int? sectionId})async{
    try{
      emit(HomeworkLoadingState());
      final response = await HomeworkServices.getHomework(context: context, classId: classId, sectionId: sectionId);
      if(response!=null && response.status == true && response.data != null){
        homeworks = response.data!.homeworks!;

        emit(HomeworkSuccessState(homeworks: homeworks, selectedIndex: _selectedIndex));
      }else{
        emit(HomeworkErrorState(response?.message ?? 'Something went wrong'));
      }
    }catch(e){
      debugPrint('Error getting homework: $e');
      emit(HomeworkErrorState('$e'));

    }
}
}
