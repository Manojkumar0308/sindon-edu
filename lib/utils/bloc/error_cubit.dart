import 'package:flutter_bloc/flutter_bloc.dart';


class ErrorCubit extends Cubit<ErrorState> {
  ErrorCubit() : super(ErrorInitial());

  void setError(String message) {
    emit(ErrorUpdated(message));
  }

  void clearError() {
    emit(ErrorInitial());
  }
}
abstract class ErrorState {}

class ErrorInitial extends ErrorState {}

class ErrorUpdated extends ErrorState {
  final String message;
  ErrorUpdated(this.message);
}
