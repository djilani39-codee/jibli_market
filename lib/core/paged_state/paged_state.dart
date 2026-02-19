import 'package:freezed_annotation/freezed_annotation.dart';


part 'paged_state.freezed.dart';

@freezed
class PagedState<T> with _$PagedState {
  const factory PagedState.loading() = _Loading;
  const factory PagedState.initial() = _Initial;
  const factory PagedState.empty() = _Empty;
  const factory PagedState.loadingMore() = _LoadingMore;
  const factory PagedState.error({required String error}) = _Error;
  const factory PagedState.newPageError({required String error}) =
      _NewPageError;
  const factory PagedState.pageLoaded({required List<T> data, int? page}) =
      _PagedLoaded;

  const factory PagedState.lastPageLoaded({required List<T> data}) =
      _lastPageLoaded;


}

extension PagedStateX<T> on PagedState<T> {
  R when<R>({
    required R Function() loading,
    required R Function() initial,
    required R Function() empty,
    required R Function() loadingMore,
    required R Function(String error) error,
    required R Function(String error) newPageError,
    required R Function(List<T> data, int? page) pageLoaded,
    required R Function(List<T> data) lastPageLoaded,
  }) {
    final s = this;
    if (s is _Loading<T>) return loading();
    if (s is _Initial<T>) return initial();
    if (s is _Empty<T>) return empty();
    if (s is _LoadingMore<T>) return loadingMore();
    if (s is _Error<T>) return error(s.error);
    if (s is _NewPageError<T>) return newPageError(s.error);
    if (s is _PagedLoaded<T>) return pageLoaded(s.data, s.page);
    if (s is _lastPageLoaded<T>) return lastPageLoaded(s.data);
    throw Exception('Unknown PagedState: $s');
  }
}