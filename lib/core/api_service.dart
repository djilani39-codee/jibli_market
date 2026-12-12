import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';

import 'exceptions/exceptions.dart';

/// Function type for error handlers
typedef ErrorHandler = void Function(Exceptions error);

/// Function type for API calls
typedef ApiCall<T> = Future<T> Function();

/// Enhanced API interceptor with `orElse`
// Future<T> apiInterceptor<T>({
//   required ApiCall<T> apiCall,
//   ErrorHandler? onNetworkError,
//   ErrorHandler? onTimeoutError,
//   ErrorHandler? onValidationError,
//   ErrorHandler? onAuthenticationError,
//   ErrorHandler? onOtherError,
//   required ErrorHandler orElse,
// }) async {
//   try {
//     // Execute the API call
//     final result = await apiCall();
//     return result;
//   } on DioException catch (e) {
//     if (e.response?.statusCode == 422 && onValidationError != null) {
//       onValidationError(const Exceptions.invalidInput());
//     } else if (e.response?.statusCode == 401 && onAuthenticationError != null) {
//       onAuthenticationError(const Exceptions.unAuthorized());
//     } else if (e.error is SocketException && onNetworkError != null) {
//       onNetworkError(const Exceptions.network());
//     } else if (onOtherError != null) {
//       onOtherError(const Exceptions.other());
//     } else {
//       orElse(const Exceptions.other());
//     }
//   } catch (error) {
//     if (onOtherError != null) {
//       onOtherError(const Exceptions.other());
//       return Future.error(error);
//     } else {
//       orElse(const Exceptions.other());
//       return Future.error(error);
//     }
//   }
//
//   return Future.error("Unknown error");
// }
// Future<T> apiInterceptor<T>({
//   required ApiCall<T> apiCall,
//   ErrorHandler? onNetworkError,
//   ErrorHandler? onTimeoutError,
//   ErrorHandler? onValidationError,
//   ErrorHandler? onAuthenticationError,
//   ErrorHandler? onOtherError,
//   required ErrorHandler orElse,
// }) async {
//   try {
//     final result = await apiCall();
//
//     /// ✅ في حالة Dio Response
//     if (result is Response) {
//       final statusCode = result.statusCode ?? 0;
//       final data = result.data;
//
//       // 🔐 Auth
//       if (statusCode == 401) {
//         (onAuthenticationError ?? orElse)(
//           const Exceptions.unAuthorized(),
//         );
//         throw const Exceptions.unAuthorized();
//       }
//
//       // 🧾 Validation
//       if (statusCode == 422) {
//         (onValidationError ?? orElse)(
//           const Exceptions.invalidInput(),
//         );
//         throw const Exceptions.invalidInput();
//       }
//
//       // ❌ Business logic error
//       if (statusCode == 200 &&
//           data is Map<String, dynamic> &&
//           data['success'] == false) {
//         (onOtherError ?? orElse)(
//           const Exceptions.other(),
//         );
//         throw const Exceptions.other();
//       }
//
//       // ✅ Success
//       return result as T;
//     }
//
//     /// ✅ في حالة API يرجّع Model مباشرة
//     return result;
//   } on DioException catch (e) {
//     // ⏱ Timeout
//     if (e.type == DioExceptionType.connectionTimeout ||
//         e.type == DioExceptionType.sendTimeout ||
//         e.type == DioExceptionType.receiveTimeout) {
//       (onTimeoutError ?? orElse)(
//         const Exceptions.other(),
//       );
//     }
//
//     // 🌐 Network
//     else if (e.error is SocketException) {
//       (onNetworkError ?? orElse)(
//         const Exceptions.network(),
//       );
//     }
//
//     // 🧾 Validation
//     else if (e.response?.statusCode == 422) {
//       (onValidationError ?? orElse)(
//         const Exceptions.invalidInput(),
//       );
//     }
//
//     // 🔐 Auth
//     else if (e.response?.statusCode == 401) {
//       (onAuthenticationError ?? orElse)(
//         const Exceptions.unAuthorized(),
//       );
//     }
//
//     // ❓ Other
//     else {
//       (onOtherError ?? orElse)(
//         const Exceptions.other(),
//       );
//     }
//
//     rethrow;
//   } catch (e) {
//     (onOtherError ?? orElse)(
//       const Exceptions.other(),
//     );
//     rethrow;
//   }
// }
Future<T> apiInterceptor<T>({
  required ApiCall<T> apiCall,
  ErrorHandler? onNetworkError,
  ErrorHandler? onTimeoutError,
  ErrorHandler? onValidationError,
  ErrorHandler? onAuthenticationError,
  ErrorHandler? onOtherError,
  required ErrorHandler orElse,
}) async {
  try {
    final result = await apiCall();

    /// ✅ إذا كان Dio Response
    if (result is Response) {
      final statusCode = result.statusCode ?? 0;
      final data = result.data;

      /// 🔐 Unauthorized
      if (statusCode == 401) {
        final exception = Exceptions.unAuthorized();

        (onAuthenticationError ?? orElse)(exception);

        throw exception;
      }

      /// 🧾 Validation
      if (statusCode == 422) {
        final exception = Exceptions.invalidInput(
          data is Map<String, dynamic> ? data['message']?.toString() : null,
        );

        (onValidationError ?? orElse)(exception);

        throw exception;
      }

      /// ❌ success = false
      if (statusCode == 200 &&
          data is Map<String, dynamic> &&
          data['success'] == false) {
        final exception = Exceptions.other(
          data['message']?.toString(),
        );

        (onOtherError ?? orElse)(exception);

        throw exception;
      }

      return result as T;
    }

    return result;
  } on DioException catch (e) {
    final data = e.response?.data;

    /// ⏱ Timeout
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      final exception = Exceptions.network();

      (onTimeoutError ?? orElse)(exception);

      throw exception;
    }

    /// 🌐 Network
    if (e.error is SocketException) {
      final exception = const Exceptions.network();

      (onNetworkError ?? orElse)(exception);

      throw exception;
    }

    /// 🧾 Validation
    if (e.response?.statusCode == 422) {
      final exception = Exceptions.invalidInput(
        data is Map<String, dynamic> ? data['message']?.toString() : null,
      );

      (onValidationError ?? orElse)(exception);

      throw exception;
    }

    /// 🔐 Unauthorized
    if (e.response?.statusCode == 401) {
      final exception = Exceptions.unAuthorized();

      (onAuthenticationError ?? orElse)(exception);

      throw exception;
    }

    /// ❌ Other API Error
    final exception = Exceptions.other(
      data is Map<String, dynamic> ? data['message']?.toString() : e.message,
    );

    (onOtherError ?? orElse)(exception);

    throw exception;
  } catch (e) {
    if (e is Exceptions) rethrow;

    // FormatException carries a clean server message; e.toString() would
    // prefix it with "FormatException: ".
    final exception = Exceptions.other(
      e is FormatException ? e.message : e.toString(),
    );

    (onOtherError ?? orElse)(exception);

    throw exception;
  }
}
