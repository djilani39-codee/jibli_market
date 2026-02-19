import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../exceptions/exceptions.dart';
abstract class BaseViewModel<T> extends Cubit<T> {
  BaseViewModel(super.initialState);

  // Method آمن للـ emit
  void safeEmit(T state) {
    if (!isClosed) {
      emit(state); // ✅ هنا مسموح لأننا داخل الـ Cubit
    }
  }
}

class BaseState<T> extends Equatable {
  final bool isLoading;
  final bool isSuccess;
  final Exceptions? exception;
  final T? data;

  BaseState(
      {this.isLoading = false,
        this.isSuccess = false,
        this.exception,
        this.data});

  /// copyWith

  BaseState<T> copyWith({
    bool isLoading = false,
    bool isSuccess = false,
    Exceptions? exception,
    T? data,
  }) {
    return BaseState<T>(
      isLoading: isLoading,
      isSuccess: isSuccess,
      exception: exception,
      data: data,
    );
  }

  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(T? data) success,
    required TResult Function(Exceptions error) error,
  }) {
    if (isLoading) {
      return loading();
    } else if (isSuccess) {
      return success(data);
    }
    return error((exception)!);
  }

  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(T? data)? success,
    TResult Function(Exceptions error)? error,
    TResult Function()? orElse,
  }) {
    if (isLoading) {
      return loading != null ? loading() : orElse!();
    } else if (isSuccess) {
      return success != null ? success(data) : orElse!();
    }
    return error != null ? error((exception)!) : orElse!();
  }

  // when or null
  TResult? whenOrNull<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(T? data)? success,
    TResult Function(Exceptions error)? error,
  }) {
    if (isLoading) {
      return loading != null ? loading() : null;
    } else if (isSuccess) {
      return success != null ? success(data) : null;
    }
    return error != null ? error((exception)!) : null;
  }

  @override
  List<Object?> get props => [
    isLoading,
    isSuccess,
    exception,
    data.hashCode,
  ];
}
extension SAFEEMIT on BlocBase<State> {
  safeEmit(State state) {
    if (!isClosed) {
      emit(state);
    }
  }
}