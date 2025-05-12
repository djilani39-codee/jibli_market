part of 'market_bloc.dart';

class MarketState {
  final List<Market> markets;

  MarketState(this.markets);

  MarketState copyWith(List<Market> markets) {
    return MarketState(markets);
  }
}

class MarketLoading extends MarketState {
  MarketLoading(
    List<Market> markets,
  ) : super(markets);
}

class MarketError extends MarketState {
  final String? error;

  MarketError(
    List<Market> markets,
    this.error,
  ) : super(markets);
}
