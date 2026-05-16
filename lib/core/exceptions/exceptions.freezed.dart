// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exceptions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Exceptions {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Exceptions);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions()';
  }
}

/// @nodoc
class $ExceptionsCopyWith<$Res> {
  $ExceptionsCopyWith(Exceptions _, $Res Function(Exceptions) __);
}

/// Adds pattern-matching-related methods to [Exceptions].
extension ExceptionsPatterns on Exceptions {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(OtherException value)? other,
    TResult Function(LocationServiceNotEnabled value)?
        locationServiceNotEnabled,
    TResult Function(LocationPermissionDeniedException value)?
        locationPermissionDenied,
    TResult Function(EmailInvalude value)? emailInvalide,
    TResult Function(InvalidCode value)? invalidCode,
    TResult Function(PhoneInvalid value)? phoneInvalid,
    TResult Function(PackageDenied value)? packageDenied,
    TResult Function(InvalidConfirmationCode value)? invalidConfirmationCode,
    TResult Function(_unAuthorized value)? unAuthorized,
    TResult Function(_invalidInput value)? invalidInput,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException() when network != null:
        return network(_that);
      case OtherException() when other != null:
        return other(_that);
      case LocationServiceNotEnabled() when locationServiceNotEnabled != null:
        return locationServiceNotEnabled(_that);
      case LocationPermissionDeniedException()
          when locationPermissionDenied != null:
        return locationPermissionDenied(_that);
      case EmailInvalude() when emailInvalide != null:
        return emailInvalide(_that);
      case InvalidCode() when invalidCode != null:
        return invalidCode(_that);
      case PhoneInvalid() when phoneInvalid != null:
        return phoneInvalid(_that);
      case PackageDenied() when packageDenied != null:
        return packageDenied(_that);
      case InvalidConfirmationCode() when invalidConfirmationCode != null:
        return invalidConfirmationCode(_that);
      case _unAuthorized() when unAuthorized != null:
        return unAuthorized(_that);
      case _invalidInput() when invalidInput != null:
        return invalidInput(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(OtherException value) other,
    required TResult Function(LocationServiceNotEnabled value)
        locationServiceNotEnabled,
    required TResult Function(LocationPermissionDeniedException value)
        locationPermissionDenied,
    required TResult Function(EmailInvalude value) emailInvalide,
    required TResult Function(InvalidCode value) invalidCode,
    required TResult Function(PhoneInvalid value) phoneInvalid,
    required TResult Function(PackageDenied value) packageDenied,
    required TResult Function(InvalidConfirmationCode value)
        invalidConfirmationCode,
    required TResult Function(_unAuthorized value) unAuthorized,
    required TResult Function(_invalidInput value) invalidInput,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException():
        return network(_that);
      case OtherException():
        return other(_that);
      case LocationServiceNotEnabled():
        return locationServiceNotEnabled(_that);
      case LocationPermissionDeniedException():
        return locationPermissionDenied(_that);
      case EmailInvalude():
        return emailInvalide(_that);
      case InvalidCode():
        return invalidCode(_that);
      case PhoneInvalid():
        return phoneInvalid(_that);
      case PackageDenied():
        return packageDenied(_that);
      case InvalidConfirmationCode():
        return invalidConfirmationCode(_that);
      case _unAuthorized():
        return unAuthorized(_that);
      case _invalidInput():
        return invalidInput(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(OtherException value)? other,
    TResult? Function(LocationServiceNotEnabled value)?
        locationServiceNotEnabled,
    TResult? Function(LocationPermissionDeniedException value)?
        locationPermissionDenied,
    TResult? Function(EmailInvalude value)? emailInvalide,
    TResult? Function(InvalidCode value)? invalidCode,
    TResult? Function(PhoneInvalid value)? phoneInvalid,
    TResult? Function(PackageDenied value)? packageDenied,
    TResult? Function(InvalidConfirmationCode value)? invalidConfirmationCode,
    TResult? Function(_unAuthorized value)? unAuthorized,
    TResult? Function(_invalidInput value)? invalidInput,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException() when network != null:
        return network(_that);
      case OtherException() when other != null:
        return other(_that);
      case LocationServiceNotEnabled() when locationServiceNotEnabled != null:
        return locationServiceNotEnabled(_that);
      case LocationPermissionDeniedException()
          when locationPermissionDenied != null:
        return locationPermissionDenied(_that);
      case EmailInvalude() when emailInvalide != null:
        return emailInvalide(_that);
      case InvalidCode() when invalidCode != null:
        return invalidCode(_that);
      case PhoneInvalid() when phoneInvalid != null:
        return phoneInvalid(_that);
      case PackageDenied() when packageDenied != null:
        return packageDenied(_that);
      case InvalidConfirmationCode() when invalidConfirmationCode != null:
        return invalidConfirmationCode(_that);
      case _unAuthorized() when unAuthorized != null:
        return unAuthorized(_that);
      case _invalidInput() when invalidInput != null:
        return invalidInput(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? network,
    TResult Function(String? message)? other,
    TResult Function()? locationServiceNotEnabled,
    TResult Function()? locationPermissionDenied,
    TResult Function()? emailInvalide,
    TResult Function()? invalidCode,
    TResult Function()? phoneInvalid,
    TResult Function(String? message)? packageDenied,
    TResult Function()? invalidConfirmationCode,
    TResult Function()? unAuthorized,
    TResult Function(String? message)? invalidInput,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException() when network != null:
        return network();
      case OtherException() when other != null:
        return other(_that.message);
      case LocationServiceNotEnabled() when locationServiceNotEnabled != null:
        return locationServiceNotEnabled();
      case LocationPermissionDeniedException()
          when locationPermissionDenied != null:
        return locationPermissionDenied();
      case EmailInvalude() when emailInvalide != null:
        return emailInvalide();
      case InvalidCode() when invalidCode != null:
        return invalidCode();
      case PhoneInvalid() when phoneInvalid != null:
        return phoneInvalid();
      case PackageDenied() when packageDenied != null:
        return packageDenied(_that.message);
      case InvalidConfirmationCode() when invalidConfirmationCode != null:
        return invalidConfirmationCode();
      case _unAuthorized() when unAuthorized != null:
        return unAuthorized();
      case _invalidInput() when invalidInput != null:
        return invalidInput(_that.message);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() network,
    required TResult Function(String? message) other,
    required TResult Function() locationServiceNotEnabled,
    required TResult Function() locationPermissionDenied,
    required TResult Function() emailInvalide,
    required TResult Function() invalidCode,
    required TResult Function() phoneInvalid,
    required TResult Function(String? message) packageDenied,
    required TResult Function() invalidConfirmationCode,
    required TResult Function() unAuthorized,
    required TResult Function(String? message) invalidInput,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException():
        return network();
      case OtherException():
        return other(_that.message);
      case LocationServiceNotEnabled():
        return locationServiceNotEnabled();
      case LocationPermissionDeniedException():
        return locationPermissionDenied();
      case EmailInvalude():
        return emailInvalide();
      case InvalidCode():
        return invalidCode();
      case PhoneInvalid():
        return phoneInvalid();
      case PackageDenied():
        return packageDenied(_that.message);
      case InvalidConfirmationCode():
        return invalidConfirmationCode();
      case _unAuthorized():
        return unAuthorized();
      case _invalidInput():
        return invalidInput(_that.message);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? network,
    TResult? Function(String? message)? other,
    TResult? Function()? locationServiceNotEnabled,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? emailInvalide,
    TResult? Function()? invalidCode,
    TResult? Function()? phoneInvalid,
    TResult? Function(String? message)? packageDenied,
    TResult? Function()? invalidConfirmationCode,
    TResult? Function()? unAuthorized,
    TResult? Function(String? message)? invalidInput,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException() when network != null:
        return network();
      case OtherException() when other != null:
        return other(_that.message);
      case LocationServiceNotEnabled() when locationServiceNotEnabled != null:
        return locationServiceNotEnabled();
      case LocationPermissionDeniedException()
          when locationPermissionDenied != null:
        return locationPermissionDenied();
      case EmailInvalude() when emailInvalide != null:
        return emailInvalide();
      case InvalidCode() when invalidCode != null:
        return invalidCode();
      case PhoneInvalid() when phoneInvalid != null:
        return phoneInvalid();
      case PackageDenied() when packageDenied != null:
        return packageDenied(_that.message);
      case InvalidConfirmationCode() when invalidConfirmationCode != null:
        return invalidConfirmationCode();
      case _unAuthorized() when unAuthorized != null:
        return unAuthorized();
      case _invalidInput() when invalidInput != null:
        return invalidInput(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class NetworkException extends Exceptions {
  const NetworkException() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is NetworkException);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions.network()';
  }
}

/// @nodoc

class OtherException extends Exceptions {
  const OtherException([this.message]) : super._();

  final String? message;

  /// Create a copy of Exceptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OtherExceptionCopyWith<OtherException> get copyWith =>
      _$OtherExceptionCopyWithImpl<OtherException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OtherException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'Exceptions.other(message: $message)';
  }
}

/// @nodoc
abstract mixin class $OtherExceptionCopyWith<$Res>
    implements $ExceptionsCopyWith<$Res> {
  factory $OtherExceptionCopyWith(
          OtherException value, $Res Function(OtherException) _then) =
      _$OtherExceptionCopyWithImpl;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$OtherExceptionCopyWithImpl<$Res>
    implements $OtherExceptionCopyWith<$Res> {
  _$OtherExceptionCopyWithImpl(this._self, this._then);

  final OtherException _self;
  final $Res Function(OtherException) _then;

  /// Create a copy of Exceptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(OtherException(
      freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class LocationServiceNotEnabled extends Exceptions {
  const LocationServiceNotEnabled() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LocationServiceNotEnabled);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions.locationServiceNotEnabled()';
  }
}

/// @nodoc

class LocationPermissionDeniedException extends Exceptions {
  const LocationPermissionDeniedException() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LocationPermissionDeniedException);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions.locationPermissionDenied()';
  }
}

/// @nodoc

class EmailInvalude extends Exceptions {
  const EmailInvalude() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is EmailInvalude);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions.emailInvalide()';
  }
}

/// @nodoc

class InvalidCode extends Exceptions {
  const InvalidCode() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InvalidCode);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions.invalidCode()';
  }
}

/// @nodoc

class PhoneInvalid extends Exceptions {
  const PhoneInvalid() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PhoneInvalid);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions.phoneInvalid()';
  }
}

/// @nodoc

class PackageDenied extends Exceptions {
  const PackageDenied([this.message]) : super._();

  final String? message;

  /// Create a copy of Exceptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PackageDeniedCopyWith<PackageDenied> get copyWith =>
      _$PackageDeniedCopyWithImpl<PackageDenied>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PackageDenied &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'Exceptions.packageDenied(message: $message)';
  }
}

/// @nodoc
abstract mixin class $PackageDeniedCopyWith<$Res>
    implements $ExceptionsCopyWith<$Res> {
  factory $PackageDeniedCopyWith(
          PackageDenied value, $Res Function(PackageDenied) _then) =
      _$PackageDeniedCopyWithImpl;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$PackageDeniedCopyWithImpl<$Res>
    implements $PackageDeniedCopyWith<$Res> {
  _$PackageDeniedCopyWithImpl(this._self, this._then);

  final PackageDenied _self;
  final $Res Function(PackageDenied) _then;

  /// Create a copy of Exceptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(PackageDenied(
      freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class InvalidConfirmationCode extends Exceptions {
  const InvalidConfirmationCode() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InvalidConfirmationCode);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions.invalidConfirmationCode()';
  }
}

/// @nodoc

class _unAuthorized extends Exceptions {
  const _unAuthorized() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _unAuthorized);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Exceptions.unAuthorized()';
  }
}

/// @nodoc

class _invalidInput extends Exceptions {
  const _invalidInput([this.message]) : super._();

  final String? message;

  /// Create a copy of Exceptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$invalidInputCopyWith<_invalidInput> get copyWith =>
      __$invalidInputCopyWithImpl<_invalidInput>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _invalidInput &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'Exceptions.invalidInput(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$invalidInputCopyWith<$Res>
    implements $ExceptionsCopyWith<$Res> {
  factory _$invalidInputCopyWith(
          _invalidInput value, $Res Function(_invalidInput) _then) =
      __$invalidInputCopyWithImpl;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$invalidInputCopyWithImpl<$Res>
    implements _$invalidInputCopyWith<$Res> {
  __$invalidInputCopyWithImpl(this._self, this._then);

  final _invalidInput _self;
  final $Res Function(_invalidInput) _then;

  /// Create a copy of Exceptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_invalidInput(
      freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
