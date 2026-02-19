// import 'dart:io';
//
// import 'package:dartz/dartz.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_cache_manager/flutter_cache_manager.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:injectable/injectable.dart';
// import 'package:market/app/infrastructure/data_sources/local_data_source/auth_local_datasource.dart';
// import 'package:market/app/infrastructure/repositories/auth_repository.dart';
// import 'package:sign_in_with_apple/sign_in_with_apple.dart';
//
// import '../../../models/failure.dart';
// import '../../../models/user.dart';
// import '../../locator.dart';
//
// part 'auth_event.dart';
//
// part 'auth_state.dart';
//
// @injectable
// class AuthBloc extends Bloc<AuthEvent, AuthState> {
//   final AuthRepository _authRepository;
//   final GoogleSignIn _googleSignIn;
//
//   String? get email => _googleSignIn.currentUser?.email;
//
//   String? get name => _googleSignIn.currentUser?.displayName;
//   AuthorizationCredentialAppleID? _appleSignIn;
//
//   AuthBloc(
//     this._googleSignIn,
//     this._authRepository,
//   ) : super(UnAuthenticated()) {
//     on<SignInRequested>((event, emit) async {
//       if (await _googleSignIn.isSignedIn() ||
//           _googleSignIn.currentUser != null) {
//         await _googleSignIn.signOut();
//       }
//       GoogleSignInAccount? googleSignInAccount = await _googleSignIn.signIn();
//       if (googleSignInAccount != null) {
//         emit(Loading());
//         try {
//           final either = await _authRepository.signIn(
//               googleSignInAccount: googleSignInAccount);
//           either.fold(
//             (failure) => emit(AuthError('حصل خطا ما, الرجاء حاول مرة اخرى')),
//             (user) {
//               // emit(Authenticated(user));
//             },
//           );
//         } catch (e) {
//           await DefaultCacheManager().emptyCache();
//           emit(UnAuthenticated());
//         }
//       } else {
//         await DefaultCacheManager().emptyCache();
//         emit(UnAuthenticated());
//       }
//     });
//     on<SignUpAppleRequested>((event, emit) async {
//       emit(Loading());
//
//       if (_appleSignIn == null) {
//         emit(AuthError('حصل خطا ما, الرجاء حاول مرة اخرى'));
//         return;
//       }
//       if (event.phone?.length != 10) {
//         emit(AuthError('الرجاء التثبت من رقم الهاتف'));
//         return;
//       }
//       try {
//         final either = await _authRepository.signUpApple(
//           phone: event.phone!,
//         );
//         either.fold(
//           (failure) => emit(
//               AuthError('حصل خطا ما, الرجاء حاول مرة اخرى'
//                   // '${failure?.cause}'
//                   '')),
//           (user) {
//             // emit(Authenticated(user));
//           },
//         );
//       } catch (e) {
//         await DefaultCacheManager().emptyCache();
//         emit(AuthError('حصل خطا ما, الرجاء حاول مرة اخرى  $e'));
//       }
//     });
//     on<SignInSignUpAppleRequested>((event, emit) async {
//       emit(Loading());
//
//       if (!await SignInWithApple.isAvailable()) {
//         return emit(AuthError('     كطع الخدمة غير متوفرة في هالت'));
//       }
//       AuthorizationCredentialAppleID appleSignIn =
//           await SignInWithApple.getAppleIDCredential(scopes: [
//         AppleIDAuthorizationScopes.email,
//         AppleIDAuthorizationScopes.fullName
//       ]);
//       try {
//         _appleSignIn = appleSignIn;
//         final either = await _authRepository.signInSignUpWithApple(
//             credential: appleSignIn);
//         either.fold(
//           (failure) => emit(
//               AuthError('حصل خطا ما, الرجاء حاول مرة اخرى'
//                   // '${failure.cause}'
//                   '')),
//           (user) {
//             // emit(Authenticated(user));
//           },
//         );
//       } catch (e) {
//         await DefaultCacheManager().emptyCache();
//         emit(AuthError('حصل خطا ما, الرجاء حاول مرة اخرى  $e'));
//       }
//     });
//
//     on<SignUpRequested>((event, emit) async {
//       emit(Loading());
//       if (event.phone.length != 10) {
//         emit(AuthError('الرجاء التثبت من رقم الهاتف'));
//         return;
//       }
//       try {
//         final either = await _authRepository.signUp(
//             googleSignInAccount: _googleSignIn.currentUser!,
//             phone: event.phone,
//             name: event.name);
//         either.fold(
//           (failure) => emit(AuthError('حصل خطا ما, الرجاء حاول مرة اخرى')),
//           (user) => emit(Authenticated(user)),
//         );
//       } catch (e) {
//         emit(UnAuthenticated());
//       }
//     });
//
//     on<SignOutRequested>((event, emit) async {
//       emit(Loading());
//
//       await _authRepository.signOut();
//       await DefaultCacheManager().emptyCache();
//       emit(UnAuthenticated());
//     });
//     on<OnUpdateProfile>((event, emit) async {
//       emit(Loading());
//       final either = await _authRepository.update(
//         name: event.name,
//         phone: event.phone,
//         points: event.points,
//       );
//       either.fold(
//         (failure) => emit(Authenticated(failure)),
//         (user) => emit(Updated(user)),
//       );
//     });
//     on<CheckSignedUser>((event, emit) async {
//       emit(Loading());
//       final logged = await _authRepository.isLogged();
//       if (logged) {
//         Either<Failure, User> either;
//         if (Platform.isIOS) {
//           either = await _authRepository.signInAgain();
//         } else {
//           either = await _authRepository.signInWithEmailAndPassword();
//         }
//         either.fold(
//           (failure) => emit(AuthError('حصل خطا ما, الرجاء حاول مرة اخرى')),
//           (user) => emit(Authenticated(user)),
//         );
//       } else {
//         await DefaultCacheManager().emptyCache();
//         emit(UnAuthenticated());
//       }
//     });
//   }
// }
//
// @injectable
// class OTPBloc extends Cubit<OTPState> {
//   OTPBloc(
//     this._authRepository,
//   ) : super(OTPInitial());
//   final AuthRepository _authRepository;
//
//   OtpResource? otp;
//
//   void sendOTP(String number) async {
//     if (state is SendingOTP) return;
//     emit(SendingOTP());
//     try {
//       final either = await _authRepository.sendOtp(
//         phone: number,
//       );
//       either.fold(
//         (failure) => emit(OTPError('حصل خطا ما, الرجاء حاول مرة اخرى')),
//         (user) {
//           otp = user;
//           emit(OPTSent(user));
//         },
//       );
//     } catch (e) {
//       emit(OTPError('حصل خطا ما, الرجاء حاول مرة اخرى'));
//     }
//   }
//
//   verifyOTP(String code) {
//     // Simulate OTP verification
//     if (code == otp!.code) {
//       emit(OPTVerifyed());
//     } else {
//       emit(OTPError("invalid_otp".tr()));
//     }
//   }
// }
