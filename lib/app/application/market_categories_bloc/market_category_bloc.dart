import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../infrastructure/models/market_category.dart';
import '../../infrastructure/repositories/marketCategory_repository.dart';

part 'market_category_event.dart';
part 'market_category_state.dart';

@injectable
class MarketCategoryBloc
    extends Bloc<MarketCategoryEvent, MarketCategoryState> {
  final MarketCategoryRepository _categoryRepository;

  MarketCategoryBloc(this._categoryRepository)
      : super(MarketCategoryState(MarketCategoryStatus.initial, ResponseMarketCategory(data: [],offres: []), null)) {
    on<GetCategoriesList>((event, emit) async {
      emit(
          state.copyWith(state.categories, MarketCategoryStatus.loading, null));
      final either = await _categoryRepository.getMarketCategories();
      either.fold(
        (failure) => emit(state.copyWith(
            state.categories, MarketCategoryStatus.error, failure.cause)),
        (categories) =>
            emit(state.copyWith(categories, MarketCategoryStatus.loaded, null)),
      );
    });
  }
}
