import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/payment_history/bloc/payment_fee_service.dart';

import 'payment_fee_states.dart';

class PaymentFeeCubit extends Cubit<PaymentFeeStates> {
  PaymentFeeCubit() : super(PaymentFeeInitialState());

  Future<void> getPaymentFee({
    required BuildContext context,
    required int? stuSessId,
  }) async {
    try {
      emit(PaymentFeeLoadingState());
      final response = await PaymentFeeService.fetchPaymentFee(
        context: context,
        studSessId: stuSessId!,
      );
      if (response != null) {
        emit(PaymentFeeSuccessState(feesModel: response));
      }
    } catch (e) {
      emit(PaymentFeeErrorState(err: '$e'));
    }
  }
}
