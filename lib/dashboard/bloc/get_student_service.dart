import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:sindon_edu_app/dashboard/model/get_student_model.dart';
import 'package:sindon_edu_app/utils/api_endpoints.dart';

import '../../auth/bloc/match_otp_cubit.dart';
import '../../utils/dio_Service/dio_service.dart';

class GetStudentService {
  static Future<GetStudentModel?> fetchStudent({
    required BuildContext context,
  }) async {
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
     final parentId = context.read<MatchOtpCubit>().parentId;

      final token = context.read<MatchOtpCubit>().bearerToken;
      if(parentId!=null){
        final url = '${ApiEndpoints.baseUrl}${ApiEndpoints.getStudents}/$parentId${ApiEndpoints.endPointStudent}';
        final headers = {"Authorization": "Bearer $token"};
        final response = await apiServiceDio.get(url, context, headers: headers);
        return GetStudentModel.fromJson(response);
      }else{
        // Fluttertoast.showToast(msg: 'Something went wrong');
        // context.go('/login');
      }

    } catch (e) {
      print(e.toString());
      return null;
    }
  }
}