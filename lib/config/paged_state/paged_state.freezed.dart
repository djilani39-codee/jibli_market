// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
