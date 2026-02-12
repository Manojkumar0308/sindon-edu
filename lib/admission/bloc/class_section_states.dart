import '../models/class_model.dart';
import '../models/sections_model.dart';

abstract class SchoolClassesState {}

class SchoolClassesInitialState extends SchoolClassesState {}

class SchoolClassesLoadingState extends SchoolClassesState {}

class SchoolClassesSuccessState extends SchoolClassesState {
  final SchoolClassesModel schoolClassesModel;

  SchoolClassesSuccessState({required this.schoolClassesModel});
}

class SchoolClassesErrorState extends SchoolClassesState {
  final String err;

  SchoolClassesErrorState({required this.err});
}

//section states
abstract class SchoolSectionsState {}

class SchoolSectionsInitialState extends SchoolSectionsState {}

class SchoolSectionsLoadingState extends SchoolSectionsState {}

class SchoolSectionsSuccessState extends SchoolSectionsState {
  final SchoolSectionModel schoolSectionModel;

  SchoolSectionsSuccessState({required this.schoolSectionModel});
}

class SchoolSectionsErrorState extends SchoolSectionsState {
  final String err;

  SchoolSectionsErrorState({required this.err});
}
