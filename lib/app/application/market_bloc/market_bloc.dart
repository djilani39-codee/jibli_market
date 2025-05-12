import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../infrastructure/models/market.dart';
import '../../infrastructure/repositories/market_repository.dart';

part 'market_event.dart';

part 'market_state.dart';

@injectable
class MarketBloc extends Bloc<MarketEvent, MarketState> {
  final MarketRepository _marketRepository;

  MarketBloc(this._marketRepository) : super(MarketState([])) {
    on<OnFetchMarketsRequested>((event, emit) async {
      emit(MarketLoading(state.markets));
      final either = await _marketRepository.getAllMarkets();
      either.fold(
        (failure) => emit(MarketError(state.markets, '')),
        (markets) => emit(MarketState(markets)),
      );
    });
  }
}
