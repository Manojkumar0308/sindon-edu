import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/bloc/match_otp_cubit.dart';
import '../../utils/api_endpoints.dart';
import '../../utils/dio_Service/dio_service.dart';
import '../model/about_us_model.dart';

class AboutUsService {
  static Future<ContentResponseModel?> fetchAboutUs({
    required BuildContext context,
    required String pageType,
  }) async {
    try{
      ApiServiceDio apiServiceDio = ApiServiceDio();


      final token = context.read<MatchOtpCubit>().bearerToken;
      final url = ApiEndpoints.baseUrl + ApiEndpoints.aboutUs;
      final headers = {"Authorization": "Bearer $token"};
      final body = {"page_type":pageType};

      final response = await apiServiceDio.post(url, context,body: body, headers: headers);
      return ContentResponseModel.fromJson(response);
    }catch(e){
      debugPrint('Error getting about us data: $e');
      return null;

    }
  }
}
