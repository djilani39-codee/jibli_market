import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api_service.dart';
import '../../../core/helpers/base_state.dart';
import '../../../data/services/auth/auth_service.dart';
import '../../../data/services/auth/request/auth_request.dart';
import '../../../models/user.dart';

class UpdateProfileVM extends Cubit<BaseState> {
  UpdateProfileVM() : super(BaseState());

  update({required User request}) async {
    if (state.isLoading) {
      return;
    }
    emit(state.copyWith(isLoading: true));

    apiInterceptor(
      apiCall: () async {
        final data = await updateProfileService(user: request);
        emit(state.copyWith(isSuccess: true));
      },
      onAuthenticationError: (error) {
        emit(
          state.copyWith(
            exception: error,
            isSuccess: false,
          ),
        );
      },
      onValidationError: (error) {
        emit(
          state.copyWith(
            exception: error,
            isSuccess: false,
          ),
        );
      },
      orElse: (error) {
        emit(
          state.copyWith(
            exception: error,
            isSuccess: false,
          ),
        );
      },
    );
  }
  loginWithApple({required LoginRequest request}) async {
    if (state.isLoading) {
      return;
    }
    emit(state.copyWith(isLoading: true));

    apiInterceptor(
      apiCall: () async {
        final data = await loginWithAppleService(request: request);
        emit(state.copyWith(isSuccess: true));
      },
      onAuthenticationError: (error) {
        emit(
          state.copyWith(
            exception: error,
            isSuccess: false,
          ),
        );
      },
      onValidationError: (error) {
        emit(
          state.copyWith(
            exception: error,
            isSuccess: false,
          ),
        );
      },
      orElse: (error) {
        emit(
          state.copyWith(
            exception: error,
            isSuccess: false,
          ),
        );
      },
    );
  }
}
