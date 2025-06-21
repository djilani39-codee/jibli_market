import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  FlutterSecureStorage get flutterSecureStorage => const FlutterSecureStorage(
        aOptions: AndroidOptions(
          encryptedSharedPreferences: true,
        ),
      );

  @lazySingleton
  http.Client get httpClient => http.Client();

  @lazySingleton
  GoogleSignIn get googleSignIn =>
      GoogleSignIn(signInOption: SignInOption.standard);

  @lazySingleton
  SignInWithApple get signInWithApple => SignInWithApple();

  @lazySingleton
  InternetConnectionChecker get internetConnectionChecker =>
      InternetConnectionChecker.createInstance(
          checkTimeout: const Duration(seconds: 10));
}
