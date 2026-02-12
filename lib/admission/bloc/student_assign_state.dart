import '../models/student_assign_model.dart';
import '../models/student_search_model.dart';

abstract class StudentAssignState {}

class StudentAssignInitialState extends StudentAssignState {}

class StudentAssignLoadingState extends StudentAssignState {}

class StudentAssignSuccessState extends StudentAssignState {
  final StudentAssignModel studentAssignModel;

  StudentAssignSuccessState({required this.studentAssignModel});
}

class StudentAssignErrorState extends StudentAssignState {
  final String err;

  StudentAssignErrorState({required this.err});
}
