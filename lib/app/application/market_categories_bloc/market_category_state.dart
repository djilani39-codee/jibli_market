part of 'market_category_bloc.dart';

enum MarketCategoryStatus {
  initial,
  loading,
  loaded,
  error,
}

class MarketCategoryState {
  final MarketCategoryStatus status;
  final ResponseMarketCategory categories;
  final String? errorMessage;
  MarketCategoryState(this.status, this.categories, this.errorMessage);

  MarketCategoryState copyWith(ResponseMarketCategory? categories,
      MarketCategoryStatus? status, String? errorMessage) {
    return MarketCategoryState(
      status ?? this.status,
      categories ?? this.categories,
      errorMessage ?? this.errorMessage,
    );
  }
}
