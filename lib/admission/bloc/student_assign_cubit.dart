import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'student_assign_service.dart';
import 'student_assign_state.dart';


class StudentAssignCubit extends Cubit<StudentAssignState>{
  StudentAssignCubit():super(StudentAssignInitialState());

  Future<void> studentAssign({required BuildContext context,required String? stusesId})async{
    try{
      emit(StudentAssignLoadingState());
      final response = await StudentAssignService.studentAssignApi(context: context, stusesId: stusesId);
      if(response!=null && response.status==true){
        emit(StudentAssignSuccessState(studentAssignModel: response));
      }else{
        emit(StudentAssignErrorState(err:response?.message??'Something went wrong'));
      }


    }catch(e){
emit(StudentAssignErrorState(err: '$e'));
    }
  }
}