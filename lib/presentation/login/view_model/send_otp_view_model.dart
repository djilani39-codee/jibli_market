import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api_service.dart';
import '../../../core/helpers/base_state.dart';
import '../../../data/services/auth/auth_service.dart';
import '../../../data/services/auth/request/auth_request.dart';
import '../../../models/user.dart';

class SendOtpViewModel extends Cubit<BaseState<OtpResource>> {
  SendOtpViewModel() : super(BaseState());

  sendOtp({required String phone}) async {
    if (state.isLoading) {
      return;
    }
    emit(state.copyWith(isLoading: true));

    apiInterceptor(
      apiCall: () async {
        final data = await sendOtpService(phone: phone);
        emit(state.copyWith(isSuccess: true, data: data));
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
