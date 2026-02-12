import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/admission/bloc/student_search_service.dart';
import 'package:sindon_edu_app/admission/bloc/student_search_state.dart';

class StudentSearchCubit extends Cubit<StudentSearchState>{
  StudentSearchCubit() : super(StudentSearchInitialState());
Future<void> studentSearch({required BuildContext context,required String admNo,required String dob,required int classId,required int sectionId})async{
  try{
    emit(StudentSearchLoadingState());
    final response = await StudentSearchService.studentSearchApi(context: context, admNo: admNo, dob: dob, classId: classId, sectionId: sectionId);
    if(response!=null && response.status==true){
      emit(StudentSearchSuccessState(studentSearchModel: response));
    }else{
      emit(StudentSearchErrorState(err:response?.message??'Something went wrong'));
    }

  }catch(e){
    emit(StudentSearchErrorState(err: '$e'));
  }
}

  void resetSearch() {
    emit(StudentSearchResetState());
  }
}