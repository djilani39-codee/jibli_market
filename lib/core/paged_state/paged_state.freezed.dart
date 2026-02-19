// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paged_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PagedState<T> {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PagedState<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PagedState<$T>()';
  }
}

/// @nodoc
class $PagedStateCopyWith<T, $Res> {
  $PagedStateCopyWith(PagedState<T> _, $Res Function(PagedState<T>) __);
}

/// Adds pattern-matching-related methods to [PagedState].
extension PagedStatePatterns<T> on PagedState<T> {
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
    TResult Function(_Loading<T> value)? loading,
    TResult Function(_Initial<T> value)? initial,
    TResult Function(_Empty<T> value)? empty,
    TResult Function(_LoadingMore<T> value)? loadingMore,
    TResult Function(_Error<T> value)? error,
    TResult Function(_NewPageError<T> value)? newPageError,
    TResult Function(_PagedLoaded<T> value)? pageLoaded,
    TResult Function(_lastPageLoaded<T> value)? lastPageLoaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Loading() when loading != null:
        return loading(_that);
      case _Initial() when initial != null:
        return initial(_that);
      case _Empty() when empty != null:
        return empty(_that);
      case _LoadingMore() when loadingMore != null:
        return loadingMore(_that);
      case _Error() when error != null:
        return error(_that);
      case _NewPageError() when newPageError != null:
        return newPageError(_that);
      case _PagedLoaded() when pageLoaded != null:
        return pageLoaded(_that);
      case _lastPageLoaded() when lastPageLoaded != null:
        return lastPageLoaded(_that);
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
    required TResult Function(_Loading<T> value) loading,
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(_Empty<T> value) empty,
    required TResult Function(_LoadingMore<T> value) loadingMore,
    required TResult Function(_Error<T> value) error,
    required TResult Function(_NewPageError<T> value) newPageError,
    required TResult Function(_PagedLoaded<T> value) pageLoaded,
    required TResult Function(_lastPageLoaded<T> value) lastPageLoaded,
  }) {
    final _that = this;
    switch (_that) {
      case _Loading():
        return loading(_that);
      case _Initial():
        return initial(_that);
      case _Empty():
        return empty(_that);
      case _LoadingMore():
        return loadingMore(_that);
      case _Error():
        return error(_that);
      case _NewPageError():
        return newPageError(_that);
      case _PagedLoaded():
        return pageLoaded(_that);
      case _lastPageLoaded():
        return lastPageLoaded(_that);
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
    TResult? Function(_Loading<T> value)? loading,
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(_Empty<T> value)? empty,
    TResult? Function(_LoadingMore<T> value)? loadingMore,
    TResult? Function(_Error<T> value)? error,
    TResult? Function(_NewPageError<T> value)? newPageError,
    TResult? Function(_PagedLoaded<T> value)? pageLoaded,
    TResult? Function(_lastPageLoaded<T> value)? lastPageLoaded,
  }) {
    final _that = this;
    switch (_that) {
      case _Loading() when loading != null:
        return loading(_that);
      case _Initial() when initial != null:
        return initial(_that);
      case _Empty() when empty != null:
        return empty(_that);
      case _LoadingMore() when loadingMore != null:
        return loadingMore(_that);
      case _Error() when error != null:
        return error(_that);
      case _NewPageError() when newPageError != null:
        return newPageError(_that);
      case _PagedLoaded() when pageLoaded != null:
        return pageLoaded(_that);
      case _lastPageLoaded() when lastPageLoaded != null:
        return lastPageLoaded(_that);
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
    TResult Function()? loading,
    TResult Function()? initial,
    TResult Function()? empty,
    TResult Function()? loadingMore,
    TResult Function(String error)? error,
    TResult Function(String error)? newPageError,
    TResult Function(List<T> data, int? page)? pageLoaded,
    TResult Function(List<T> data)? lastPageLoaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Loading() when loading != null:
        return loading();
      case _Initial() when initial != null:
        return initial();
      case _Empty() when empty != null:
        return empty();
      case _LoadingMore() when loadingMore != null:
        return loadingMore();
      case _Error() when error != null:
        return error(_that.error);
      case _NewPageError() when newPageError != null:
        return newPageError(_that.error);
      case _PagedLoaded() when pageLoaded != null:
        return pageLoaded(_that.data, _that.page);
      case _lastPageLoaded() when lastPageLoaded != null:
        return lastPageLoaded(_that.data);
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
    required TResult Function() loading,
    required TResult Function() initial,
    required TResult Function() empty,
    required TResult Function() loadingMore,
    required TResult Function(String error) error,
    required TResult Function(String error) newPageError,
    required TResult Function(List<T> data, int? page) pageLoaded,
    required TResult Function(List<T> data) lastPageLoaded,
  }) {
    final _that = this;
    switch (_that) {
      case _Loading():
        return loading();
      case _Initial():
        return initial();
      case _Empty():
        return empty();
      case _LoadingMore():
        return loadingMore();
      case _Error():
        return error(_that.error);
      case _NewPageError():
        return newPageError(_that.error);
      case _PagedLoaded():
        return pageLoaded(_that.data, _that.page);
      case _lastPageLoaded():
        return lastPageLoaded(_that.data);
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
    TResult? Function()? loading,
    TResult? Function()? initial,
    TResult? Function()? empty,
    TResult? Function()? loadingMore,
    TResult? Function(String error)? error,
    TResult? Function(String error)? newPageError,
    TResult? Function(List<T> data, int? page)? pageLoaded,
    TResult? Function(List<T> data)? lastPageLoaded,
  }) {
    final _that = this;
    switch (_that) {
      case _Loading() when loading != null:
        return loading();
      case _Initial() when initial != null:
        return initial();
      case _Empty() when empty != null:
        return empty();
      case _LoadingMore() when loadingMore != null:
        return loadingMore();
      case _Error() when error != null:
        return error(_that.error);
      case _NewPageError() when newPageError != null:
        return newPageError(_that.error);
      case _PagedLoaded() when pageLoaded != null:
        return pageLoaded(_that.data, _that.page);
      case _lastPageLoaded() when lastPageLoaded != null:
        return lastPageLoaded(_that.data);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Loading<T> implements PagedState<T> {
  const _Loading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Loading<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PagedState<$T>.loading()';
  }
}

/// @nodoc

class _Initial<T> implements PagedState<T> {
  const _Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Initial<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PagedState<$T>.initial()';
  }
}

/// @nodoc

class _Empty<T> implements PagedState<T> {
  const _Empty();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Empty<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PagedState<$T>.empty()';
  }
}

/// @nodoc

class _LoadingMore<T> implements PagedState<T> {
  const _LoadingMore();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _LoadingMore<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PagedState<$T>.loadingMore()';
  }
}

/// @nodoc

class _Error<T> implements PagedState<T> {
  const _Error({required this.error});

  final String error;

  /// Create a copy of PagedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ErrorCopyWith<T, _Error<T>> get copyWith =>
      __$ErrorCopyWithImpl<T, _Error<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Error<T> &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'PagedState<$T>.error(error: $error)';
  }
}

/// @nodoc
abstract mixin class _$ErrorCopyWith<T, $Res>
    implements $PagedStateCopyWith<T, $Res> {
  factory _$ErrorCopyWith(_Error<T> value, $Res Function(_Error<T>) _then) =
      __$ErrorCopyWithImpl;
  @useResult
  $Res call({String error});
}

/// @nodoc
class __$ErrorCopyWithImpl<T, $Res> implements _$ErrorCopyWith<T, $Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error<T> _self;
  final $Res Function(_Error<T>) _then;

  /// Create a copy of PagedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(_Error<T>(
      error: null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _NewPageError<T> implements PagedState<T> {
  const _NewPageError({required this.error});

  final String error;

  /// Create a copy of PagedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NewPageErrorCopyWith<T, _NewPageError<T>> get copyWith =>
      __$NewPageErrorCopyWithImpl<T, _NewPageError<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NewPageError<T> &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'PagedState<$T>.newPageError(error: $error)';
  }
}

/// @nodoc
abstract mixin class _$NewPageErrorCopyWith<T, $Res>
    implements $PagedStateCopyWith<T, $Res> {
  factory _$NewPageErrorCopyWith(
          _NewPageError<T> value, $Res Function(_NewPageError<T>) _then) =
      __$NewPageErrorCopyWithImpl;
  @useResult
  $Res call({String error});
}

/// @nodoc
class __$NewPageErrorCopyWithImpl<T, $Res>
    implements _$NewPageErrorCopyWith<T, $Res> {
  __$NewPageErrorCopyWithImpl(this._self, this._then);

  final _NewPageError<T> _self;
  final $Res Function(_NewPageError<T>) _then;

  /// Create a copy of PagedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(_NewPageError<T>(
      error: null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _PagedLoaded<T> implements PagedState<T> {
  const _PagedLoaded({required final List<T> data, this.page}) : _data = data;

  final List<T> _data;
  List<T> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  final int? page;

  /// Create a copy of PagedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PagedLoadedCopyWith<T, _PagedLoaded<T>> get copyWith =>
      __$PagedLoadedCopyWithImpl<T, _PagedLoaded<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PagedLoaded<T> &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.page, page) || other.page == page));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), page);

  @override
  String toString() {
    return 'PagedState<$T>.pageLoaded(data: $data, page: $page)';
  }
}

/// @nodoc
abstract mixin class _$PagedLoadedCopyWith<T, $Res>
    implements $PagedStateCopyWith<T, $Res> {
  factory _$PagedLoadedCopyWith(
          _PagedLoaded<T> value, $Res Function(_PagedLoaded<T>) _then) =
      __$PagedLoadedCopyWithImpl;
  @useResult
  $Res call({List<T> data, int? page});
}

/// @nodoc
class __$PagedLoadedCopyWithImpl<T, $Res>
    implements _$PagedLoadedCopyWith<T, $Res> {
  __$PagedLoadedCopyWithImpl(this._self, this._then);

  final _PagedLoaded<T> _self;
  final $Res Function(_PagedLoaded<T>) _then;

  /// Create a copy of PagedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = null,
    Object? page = freezed,
  }) {
    return _then(_PagedLoaded<T>(
      data: null == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<T>,
      page: freezed == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _lastPageLoaded<T> implements PagedState<T> {
  const _lastPageLoaded({required final List<T> data}) : _data = data;

  final List<T> _data;
  List<T> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  /// Create a copy of PagedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$lastPageLoadedCopyWith<T, _lastPageLoaded<T>> get copyWith =>
      __$lastPageLoadedCopyWithImpl<T, _lastPageLoaded<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _lastPageLoaded<T> &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_data));

  @override
  String toString() {
    return 'PagedState<$T>.lastPageLoaded(data: $data)';
  }
}

/// @nodoc
abstract mixin class _$lastPageLoadedCopyWith<T, $Res>
    implements $PagedStateCopyWith<T, $Res> {
  factory _$lastPageLoadedCopyWith(
          _lastPageLoaded<T> value, $Res Function(_lastPageLoaded<T>) _then) =
      __$lastPageLoadedCopyWithImpl;
  @useResult
  $Res call({List<T> data});
}

/// @nodoc
class __$lastPageLoadedCopyWithImpl<T, $Res>
    implements _$lastPageLoadedCopyWith<T, $Res> {
  __$lastPageLoadedCopyWithImpl(this._self, this._then);

  final _lastPageLoaded<T> _self;
  final $Res Function(_lastPageLoaded<T>) _then;

  /// Create a copy of PagedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = null,
  }) {
    return _then(_lastPageLoaded<T>(
      data: null == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<T>,
    ));
  }
}

// dart format on
