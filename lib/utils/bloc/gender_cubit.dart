import 'package:flutter_bloc/flutter_bloc.dart';

import '../../refer_school/view/refer_school.dart';

class GenderCubit extends Cubit<Gender?> {
  GenderCubit() : super(null);

  void selectGender(Gender gender) {
    emit(gender);
    print('Selected Gender: $gender');
  }
}
