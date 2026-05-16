import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api_service.dart';
import '../../../core/helpers/base_state.dart';
import '../../../data/services/auth/auth_service.dart';
import '../../../data/services/auth/request/auth_request.dart';

class SignUpViewModel extends Cubit<BaseState> {
  SignUpViewModel() : super(BaseState());

  singUp({required LoginRequest request}) async {
    if (state.isLoading) {
      return;
    }
    emit(state.copyWith(isLoading: true));

    apiInterceptor(
      apiCall: () async {
        final data = await signUpService(request: request);
        emit(state.copyWith(isSuccess: true));
      },
      onAuthenticationError: (error) {
        emit(state.copyWith(exception: error));
      },
      onValidationError: (error) {
        emit(state.copyWith(exception: error));
      },
      orElse: (error) {
        emit(state.copyWith(exception: error));
      },
    );
  }

}
