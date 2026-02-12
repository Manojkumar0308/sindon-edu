import '../model/get_student_model.dart';

abstract class GetStudentsStates {}
class GetStudentInitialState extends GetStudentsStates{}
class GetStudentLoadingState extends GetStudentsStates{}
class GetStudentSuccessState extends GetStudentsStates{
  final List<GetStudentData> students;
  final int selectedIndex;
  GetStudentSuccessState(this.students, {required this.selectedIndex});
}
class GetStudentErrorState extends GetStudentsStates{
  final String err;
  GetStudentErrorState(this.err);

}