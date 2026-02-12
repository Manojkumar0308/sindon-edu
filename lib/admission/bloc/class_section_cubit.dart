import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/class_services.dart';
import 'class_section_states.dart';

class ClassCubit extends Cubit<SchoolClassesState> {
  ClassCubit() : super(SchoolClassesInitialState());
  Future<void> getClass({required BuildContext context}) async {
    try {
      emit(SchoolClassesLoadingState());
      final response = await ClassAndSectionServices.fetchClass(
        context: context,
      );
      if (response != null && response.status == true) {
        emit(SchoolClassesSuccessState(schoolClassesModel: response));
      } else if (response?.status == false && response?.statusCode == 422) {
        emit(
          SchoolClassesErrorState(
            err: response?.errors["mobile"][0] ?? "Something went wrong",
          ),
        );
      }
    } catch (e) {
      emit(SchoolClassesErrorState(err: '$e'));
    }
  }
}

//Section Cubit
class SectionCubit extends Cubit<SchoolSectionsState> {
  SectionCubit() : super(SchoolSectionsInitialState());
  Future<void> getSections({
    required BuildContext context,
    required int classId,
  }) async {
    try {
      emit(SchoolSectionsLoadingState());
      final response = await ClassAndSectionServices.fetchSections(
        context: context,
        classId: classId,
      );
      if (response != null && response.status == true) {
        emit(SchoolSectionsSuccessState(schoolSectionModel: response));
      } else if (response?.status == false && response?.statusCode == 422) {
        emit(
          SchoolSectionsErrorState(
            err: response?.errors["mobile"][0] ?? "Something went wrong",
          ),
        );
      }
    } catch (e) {
      emit(SchoolSectionsErrorState(err: '$e'));
    }
  }
}
