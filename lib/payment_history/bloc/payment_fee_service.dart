import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/payment_history/model/payment_fee_model.dart';
import 'package:sindon_edu_app/utils/api_endpoints.dart';
import 'package:sindon_edu_app/utils/dio_Service/dio_service.dart';

import '../../auth/bloc/match_otp_cubit.dart';

class PaymentFeeService {
  static Future<FeesModel?> fetchPaymentFee({
    required BuildContext context,
    required int studSessId,
  }) async {
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
      final url =
          '${ApiEndpoints.baseUrl}${ApiEndpoints.paymentFee}/$studSessId${ApiEndpoints.endPointStudent}';
      final token = context.read<MatchOtpCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final response = await apiServiceDio.get(url, context, headers: headers);


      return FeesModel.fromJson(response);
    } catch (e) {
      debugPrint('Exception in payment Fee $e');
      return null;
    }
  }
}
