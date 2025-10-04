part of 'auth_bloc.dart';

abstract class AuthEvent {}

class SignInRequested extends AuthEvent {
  SignInRequested();
}

class SignInSignUpAppleRequested extends AuthEvent {


  SignInSignUpAppleRequested();
}

class SignUpAppleRequested extends AuthEvent {
  final String? phone;

  SignUpAppleRequested({this.phone});
}

class SignUpRequested extends AuthEvent {
  final String phone;
  final String name;

  SignUpRequested(this.phone, this.name);
}

class SignOutRequested extends AuthEvent {}

class CheckSignedUser extends AuthEvent {}

class OnUpdateProfile extends AuthEvent {
  final String name;
  final String phone;
  final String points;

  OnUpdateProfile(this.name, this.phone, this.points);
}
