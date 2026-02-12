import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/get_student_model.dart';
import 'get_student_service.dart';
import 'get_students_states.dart';


class GetStudentCubit extends Cubit<GetStudentsStates> {
  GetStudentCubit() : super(GetStudentInitialState());

  List<GetStudentData> _students = [];
  int _selectedIndex = 0;

  Future<void> fetchStudent({required BuildContext context}) async {
    emit(GetStudentLoadingState());

    final response = await GetStudentService.fetchStudent(context: context);

    if (response != null && response.status == true && response.data != null) {
      _students = response.data!;
      emit(GetStudentSuccessState(_students, selectedIndex: _selectedIndex));
    } else {
      emit(GetStudentErrorState(response?.message ?? 'Something went wrong'));
    }
  }

  // 🔥 student switch
  void selectStudent(int index) {
    _selectedIndex = index;
    emit(GetStudentSuccessState(_students, selectedIndex: _selectedIndex));
  }
}