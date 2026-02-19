import 'package:dartz/dartz.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:market/app/infrastructure/data_sources/local_data_source/auth_local_datasource.dart';
import 'package:market/app/locator.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../core/error/exceptions.dart';
import '../../../models/failure.dart';
import '../../../models/user.dart';
import '../data_sources/remote_data_source/auth_remote_datasource.dart';
import '../models/user.dart';

// @lazySingleton
class AuthRepository {
  final AuthLocalDataSource _authLocalDataSource;
  final AuthRemoteDataSource _authRemoteDataSource;
  final InternetConnectionChecker _internetConnectionChecker;
  final GoogleSignIn _googleSignIn;

  AuthRepository(
    this._authLocalDataSource,
    this._authRemoteDataSource,
    this._internetConnectionChecker,
    this._googleSignIn,
  );

  Future<void> signOut() async {
    await _authLocalDataSource.removeSignedUser();
    // await _googleSignIn.currentUser?.clearAuthCache();
    await _googleSignIn.signOut();
  }

  Future<Either<Failure, User>> signIn({
    required GoogleSignInAccount googleSignInAccount,
  }) async {
    if (await _internetConnectionChecker.hasConnection) {
      try {
        final user = await _authRemoteDataSource.signIn(
            googleSignInAccount.email, googleSignInAccount.id);
        await _authLocalDataSource.saveSignedUser(user);
        await _authLocalDataSource.saveGoogleId(googleSignInAccount.id);
        return Right(user);
      } on UserNotFoundException {
        return Left(SignInFailure('User not found in the database'));
      } on ResponseException {
        return Left(ServerFailure("Server didn't respond"));
      }
    }
    return Left(ConnectionFailure('Connection lost'));
  }

  Future<Either<Failure, User>> signInSignUpWithApple({
    required AuthorizationCredentialAppleID credential,
    String? phone,
  }) async {
    if (await _internetConnectionChecker.hasConnection) {
      try {
        if (credential.userIdentifier == null ||
            credential.userIdentifier!.isEmpty) {
          return Left(SignInFailure(
              'Apple credential does not contain a user identifier'));
        }

        final fullName = [credential.familyName, credential.givenName]
            .where((e) => e != null && e.trim().isNotEmpty)
            .join(' ');

        final user = await _authRemoteDataSource.signInUpApple(
            id: credential.userIdentifier, name: fullName, phone: phone);
        await _authLocalDataSource.saveSignedUser(user);
        return Right(user);
      } on UserNotFoundException catch (e) {
        return Left(SignInFailure('User not found in the database ${e.cause}'));
      } on ResponseException catch (e) {
        return Left(ServerFailure("Server didn't respond $e"));
      }
    }
    return Left(ConnectionFailure('Connection lost'));
  }

  Future<Either<Failure, User>> signInWithEmailAndPassword() async {
    if (await _internetConnectionChecker.hasConnection) {
      try {
        final savedUser = await _authLocalDataSource.getSignedUser();
        final password = await _authLocalDataSource.getGoogleId();
        final user =
            await _authRemoteDataSource.signIn(savedUser.email!, password);
        return Right(user);
      } on UserNotFoundException {
        return Left(SignInFailure('User not found in the database'));
      } on ResponseException {
        return Left(ServerFailure("Server didn't respond"));
      } on CacheException {
        await DefaultCacheManager().emptyCache();
        return Left(SignInFailure('Cache Exception'));
      }
    }
    return Left(ConnectionFailure('Connection lost'));
  }

  Future<Either<Failure, User>> signInAgain() async {
    if (await _internetConnectionChecker.hasConnection) {
      try {
        final savedUser = await _authLocalDataSource.getSignedUser();
        final user = await _authRemoteDataSource.signInUpApple(
          name: savedUser.name!,
          id: savedUser.email?.split("@").first,
        );
        return Right(user);
      } on UserNotFoundException {
        return Left(SignInFailure('User not found in the database'));
      } on ResponseException {
        return Left(ServerFailure("Server didn't respond"));
      } on CacheException {
        await DefaultCacheManager().emptyCache();
        return Left(SignInFailure('Cache Exception'));
      }
    }
    return Left(ConnectionFailure('Connection lost'));
  }

  Future<Either<Failure, User>> getSignedUser() async {
    try {
      final user = await _authLocalDataSource.getSignedUser();
      return Right(user);
    } catch (e) {
      return Left(StorageFailure(''));
    }
  }

  Future<Either<Failure, User>> signUp({
    required GoogleSignInAccount googleSignInAccount,
    required String name,
    required String phone,
  }) async {
    try {
      final User user = await _authRemoteDataSource.signUp(
          user: User(
        email: googleSignInAccount.email,
        password: googleSignInAccount.id,
        phone: phone,
        name: name,
      ));

      await _authLocalDataSource.saveSignedUser(user);
      return Right(user);
    } catch (e) {
      return Left(SignInFailure(''));
    }
  }

  Future<Either<Failure, User>> signUpApple({
    required String phone,
  }) async {
    try {
      final User userData = await sl<AuthLocalDataSource>().getSignedUser();

      final User user = await _authRemoteDataSource.signUp(
          user: User(
        email: userData.email,
        password: "123456789",
        phone: phone,
        name: userData.name,
      ));

      await _authLocalDataSource.saveSignedUser(user);
      return Right(user);
    } catch (e) {
      return Left(SignInFailure(''));
    }
  }

  Future<Either<Failure, OtpResource>> sendOtp({
    required String phone,
  }) async {
    try {
      final OtpResource user =
          await _authRemoteDataSource.sendOtp(phone: phone);
      return Right(user);
    } catch (e) {
      return Left(SignInFailure(''));
    }
  }

  Future<bool> isLogged() async {
    return await _authLocalDataSource.isLogged();
  }

  Future<Either<User, User>> update({
    required String name,
    required String phone,
    required String points,
  }) async {
    try {
      final user = await _authLocalDataSource.getSignedUser();
      user.name = name;
      user.phone = phone;
      user.address = points;
      final newUser = await _authRemoteDataSource.update(user);
      await _authLocalDataSource.saveSignedUser(newUser);
      return Right(newUser);
    } catch (e) {
      final user = await _authLocalDataSource.getSignedUser();
      return Left(user);
    }
  }
}
