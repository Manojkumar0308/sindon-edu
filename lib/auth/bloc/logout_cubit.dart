

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../service/auth_Service.dart';
import 'logout_state.dart';

class LogoutCubit extends Cubit<LogOutStates>{
  LogoutCubit() : super(LogOutInitialState());

  Future<Map<String,dynamic>?> logout({required BuildContext context}) async {
    try{
      final pref = await SharedPreferences.getInstance();
emit(LogOutLoadingState());
final response = await AuthService.logOut(context: context);
if(response!=null && response['status']==true){
  pref.clear();
  Fluttertoast.showToast(msg: response['message']);
  emit(LogOutSuccessState(logOutModel: response));
}else{
  emit(LogOutErrorState(response!['message']));
  Fluttertoast.showToast(msg: response['message']);
}
return response;
    }catch(e){
emit(LogOutErrorState(e.toString()));
return null;
    }
  }

}