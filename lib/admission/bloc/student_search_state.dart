import '../models/student_search_model.dart';

abstract class StudentSearchState {}

class StudentSearchInitialState extends StudentSearchState {}

class StudentSearchLoadingState extends StudentSearchState {}

class StudentSearchSuccessState extends StudentSearchState {
  final StudentSearchModel studentSearchModel;

  StudentSearchSuccessState({required this.studentSearchModel});
}

class StudentSearchErrorState extends StudentSearchState {
  final String err;

  StudentSearchErrorState({required this.err});
}
class StudentSearchResetState extends StudentSearchState {}
