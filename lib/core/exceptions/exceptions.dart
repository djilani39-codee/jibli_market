import 'dart:io';

import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exceptions.freezed.dart';

extension ExceptionHandeler on DioException {
  Exceptions handelException() {
    if (response?.statusCode == 422) {
      if ((response?.data["message"] as String?)?.contains("phone") ?? false) {
        return const Exceptions.phoneInvalid();
      } else if ((response?.data["message"] as String?)?.contains("email") ??
          false) {
        return const Exceptions.emailInvalide();
      }
      return  Exceptions.invalidInput(response?.data["message"]as String?);
    }

    if (response?.statusCode == 401) {
      return const Exceptions.unAuthorized();
    }

    if (error is SocketException) {
      return const Exceptions.network();
    }

    if (type == DioExceptionType.connectionTimeout ||
        type == DioExceptionType.sendTimeout) {
      return const Exceptions.network();
    }

    return const Exceptions.other();
  }
}

@freezed
class Exceptions with _$Exceptions implements Exception {
  const Exceptions._() : super();

  const factory Exceptions.network() = NetworkException;

  const factory Exceptions.other([String? message]) = OtherException;

  const factory Exceptions.locationServiceNotEnabled() =
      LocationServiceNotEnabled;

  const factory Exceptions.locationPermissionDenied() =
      LocationPermissionDeniedException;

  const factory Exceptions.emailInvalide() = EmailInvalude;
  const factory Exceptions.invalidCode() = InvalidCode;
  const factory Exceptions.phoneInvalid() = PhoneInvalid;
  const factory Exceptions.packageDenied([String? message]) = PackageDenied;

  const factory Exceptions.invalidConfirmationCode() = InvalidConfirmationCode;
  const factory Exceptions.unAuthorized() = _unAuthorized;
  const factory Exceptions.invalidInput([String? message]) = _invalidInput;
}
