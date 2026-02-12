import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/bloc/match_otp_cubit.dart';
import '../../utils/api_endpoints.dart';
import '../../utils/dio_Service/dio_service.dart';
import '../model/support_model.dart';

class SupportService {
  static Future<SupportModel?> fetchSupport({required BuildContext context})async{
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.support;

      final token = context.read<MatchOtpCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final response = await apiServiceDio.get(url, context, headers: headers);


      return SupportModel.fromJson(response);
    } catch (e) {
      debugPrint('Exception in notification api $e');
      return null;
    }
  }
}