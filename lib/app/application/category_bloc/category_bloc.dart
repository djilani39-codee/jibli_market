import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../infrastructure/models/category.dart';
import '../../infrastructure/models/market.dart';
import '../../infrastructure/repositories/category_repository.dart';

part 'category_event.dart';
part 'category_state.dart';

@injectable
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository _categoryRepository;

  CategoryBloc(this._categoryRepository)
      : super(CategoryState([], CategoryStates.loading)) {
    on<OnFetchCategoriesRequested>((event, emit) async {
      emit(state.copyWith(state.categories, CategoryStates.loading));
      final either =
          await _categoryRepository.getCategoriesOfMarket(event.market.id!);
      either.fold(
        (failure) =>
            emit(state.copyWith(state.categories, CategoryStates.error)),
        (categories) => emit(state.copyWith(categories, CategoryStates.loaded)),
      );
    });
  }
}
