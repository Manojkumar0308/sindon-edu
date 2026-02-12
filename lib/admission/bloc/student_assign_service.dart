import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/admission/models/student_assign_model.dart';

import '../../auth/bloc/match_otp_cubit.dart';
import '../../utils/api_endpoints.dart';
import '../../utils/dio_Service/dio_service.dart';

class StudentAssignService {
  static Future<StudentAssignModel?> studentAssignApi({required BuildContext context,required String? stusesId})async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.assignStudent;
      final token = context.read<MatchOtpCubit>().bearerToken;
      final parentId = context.read<MatchOtpCubit>().parentId;
      final headers = {"Authorization": "Bearer $token"};
      final body={"parent_user_id": parentId.toString(), "student_session_id": stusesId};
      final response = await api.post(url, context,body: body,headers: headers);
      return StudentAssignModel.fromJson(response);
    }catch(e){

      print('exception in student assign $e');
      return null;
    }
  }
}