import 'package:flutter_bloc/flutter_bloc.dart';

import 'add_ward_states.dart';

class AddWardCubit extends Cubit<AddWardStates>{
  AddWardCubit() : super(AddWardInitialState());

}