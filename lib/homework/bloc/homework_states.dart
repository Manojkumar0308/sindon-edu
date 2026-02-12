import 'package:sindon_edu_app/homework/model/homework_model.dart';

import '../../dashboard/model/student_model.dart';

abstract class HomeworkStates {}
class HomeworkInitialState extends HomeworkStates{}
class HomeworkLoadingState extends HomeworkStates{}
class HomeworkSuccessState extends HomeworkStates{
  final List<Homework> homeworks;
  final int selectedIndex;

  HomeworkSuccessState({
    required this.homeworks,
    required this.selectedIndex,
  });
}
class HomeworkErrorState extends HomeworkStates{
  final String message;
  HomeworkErrorState(this.message);
}