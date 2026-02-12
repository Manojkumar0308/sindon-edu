import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'about_us_service.dart';
import 'about_us_state.dart';

class AboutUsCubit extends Cubit<AboutUsState>{
  AboutUsCubit() : super(AboutUsInitialState());

  Future<void> getAboutUs({required BuildContext context, required String pageType}) async{
    try{
      emit(AboutUsLoadingState());
      final response = await AboutUsService.fetchAboutUs(pageType: pageType, context: context);
      if(response != null && response.status==true){
        emit(AboutUsSuccessState(response));
      }else{
        emit(AboutUsErrorState(response?.message??'Something went wrong'));
      }
    }catch(e){
      emit(AboutUsErrorState(e.toString()));
    }
  }
}