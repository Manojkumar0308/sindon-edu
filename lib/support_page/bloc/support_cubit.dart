import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/support_page/bloc/support_service.dart';

import 'support_states.dart';

class SupportCubit extends Cubit<SupportStates>{
  SupportCubit():super(SupportInitialState());

  Future<void> getSupport({required BuildContext context})async{
    try{
      emit(SupportLoadingState());

      final response = await SupportService.fetchSupport(context: context);
      if(response!=null && response.status == true){
        emit(SupportSuccessState(response));
      }else{
        emit(SupportErrorState(response?.message??'Something went wrong'));
      }
    }catch(e){
      emit(SupportErrorState(e.toString()));
    }
  }
}


