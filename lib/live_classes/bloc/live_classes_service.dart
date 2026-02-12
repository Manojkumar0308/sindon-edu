import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/homework/model/homework_model.dart';
import 'package:sindon_edu_app/utils/api_endpoints.dart';

import '../../auth/bloc/match_otp_cubit.dart';
import '../../utils/dio_Service/dio_service.dart';
import '../model/live_classes_model.dart';

class LiveClassServices {
  static Future<LiveClassesModel?> getLiveClass({required BuildContext context,required int? classId, required int? sectionId}) async{
    try{
      ApiServiceDio apiServiceDio = ApiServiceDio();


      final token = context.read<MatchOtpCubit>().bearerToken;
      final url = ApiEndpoints.baseUrl + ApiEndpoints.liveClasses;
      final headers = {"Authorization": "Bearer $token"};
      final body = {"class_id":classId,  "section_id": sectionId};
      final response = await apiServiceDio.post(url, context,body: body, headers: headers);
      return LiveClassesModel.fromJson(response);
    }catch(e){
      debugPrint('Error getting live classes: $e');
      return null;

    }
  }
}