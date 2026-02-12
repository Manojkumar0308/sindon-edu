import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/bloc/match_otp_cubit.dart';
import '../../utils/api_endpoints.dart';
import '../../utils/dio_Service/dio_service.dart';
import '../model/notification_model.dart';

class NotificationService {
  static Future<NotificationResponseModel?> fetchNotification({
    required BuildContext context,
    required int page,
    required int limit,
    int? classId,
    int? sectionId,
  }) async {
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.notifications;

      final token = context.read<MatchOtpCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};

      final queryParams = {
        "page": page,
        "limit": limit,
        if (classId != null) "class_id": classId,
        if (sectionId != null) "section_id": sectionId,
      };

      final response = await apiServiceDio.get(
        url,
        context,
        headers: headers,
        queryParams: queryParams,
      );

      return NotificationResponseModel.fromJson(response);
    } catch (e) {
      debugPrint('Exception in notification api $e');
      return null;
    }
  }
}

