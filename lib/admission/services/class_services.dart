import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/admission/models/sections_model.dart';
import 'package:sindon_edu_app/auth/bloc/match_otp_cubit.dart';
import 'package:sindon_edu_app/utils/api_endpoints.dart';
import 'package:sindon_edu_app/utils/dio_Service/dio_service.dart';

import '../models/class_model.dart';

class ClassAndSectionServices {
  static Future<SchoolClassesModel?> fetchClass({
    required BuildContext context,
  }) async {
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.classes;
      final token = context.read<MatchOtpCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final response = await apiServiceDio.get(url, context, headers: headers);
      return SchoolClassesModel.fromJson(response);
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  static Future<SchoolSectionModel?> fetchSections({
    required BuildContext context,
    required int classId,
  }) async {
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
      final url =
          "${ApiEndpoints.baseUrl}${ApiEndpoints.classes}/$classId${ApiEndpoints.sections}";
      final token = context.read<MatchOtpCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final response = await apiServiceDio.get(url, context, headers: headers);
      return SchoolSectionModel.fromJson(response);
    } catch (e) {
      print(e.toString());
      return null;
    }
  }
}
