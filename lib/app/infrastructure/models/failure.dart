class Failure {
  final String? cause;

  Failure(this.cause);
}

class SignInFailure extends Failure {
  SignInFailure(super.cause);
}

class ServerFailure extends Failure {
  ServerFailure(super.cause);
}

class AppClosed extends Failure {
  AppClosed(super.cause);
}

class ConnectionFailure extends Failure {
  ConnectionFailure(super.cause);
}

class PermissionFailure extends Failure {
  PermissionFailure(super.cause);
}

class StorageFailure extends Failure {
  StorageFailure(super.cause);
}
