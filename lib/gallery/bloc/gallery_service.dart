import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/gallery/model/gallery_model.dart';

import '../../auth/bloc/match_otp_cubit.dart';
import '../../utils/api_endpoints.dart';
import '../../utils/dio_Service/dio_service.dart';

class GalleryService {
  static Future<GalleryResponseModel?> fetchGallery({required BuildContext context})async{
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.galleryList;
      final token = context.read<MatchOtpCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final response = await apiServiceDio.get(url, context, headers: headers);
      return GalleryResponseModel.fromJson(response);
    } catch (e) {
      print('Exception in gallery fetch $e');
      return null;
    }
  }
}