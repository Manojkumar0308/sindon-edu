import '../model/payment_fee_model.dart';

abstract class PaymentFeeStates {}

class PaymentFeeInitialState extends PaymentFeeStates {}

class PaymentFeeLoadingState extends PaymentFeeStates {}

class PaymentFeeSuccessState extends PaymentFeeStates {
  final FeesModel feesModel;

  PaymentFeeSuccessState({required this.feesModel});
}

class PaymentFeeErrorState extends PaymentFeeStates {
  final String err;

  PaymentFeeErrorState({required this.err});
}
