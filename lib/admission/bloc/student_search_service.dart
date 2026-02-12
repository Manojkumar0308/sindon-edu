import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/bloc/match_otp_cubit.dart';
import '../../utils/api_endpoints.dart';
import '../../utils/dio_Service/dio_service.dart';
import '../models/student_search_model.dart';

class StudentSearchService {
  static Future<StudentSearchModel?> studentSearchApi({required BuildContext context,required String admNo,required String dob,required int classId,required int sectionId})async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.studentSearch;
      final token = context.read<MatchOtpCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final body={
    "admission_no": admNo,
    "dob": dob,  "class_id": classId,  "section_id": sectionId
    };
      final response = await api.post(url, context,body: body,headers: headers);
      return StudentSearchModel.fromJson(response);
    }catch(e){

print('exception in student search $e');
return null;
    }
  }
}