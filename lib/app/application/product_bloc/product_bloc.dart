import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/models/category.dart';
import 'package:market/app/infrastructure/models/product.dart';
import 'package:market/app/infrastructure/repositories/product_repository.dart';

import '../../infrastructure/models/market.dart';

part 'product_event.dart';

part 'product_state.dart';

@injectable
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository _productRepository;

  ProductBloc(this._productRepository)
      : super(ProductState([], ProductsStates.loading)) {
    on<OnFetchProductsRequested>((event, emit) async {
      emit(state.copyWith(state.products, ProductsStates.loading));
      final either = await _productRepository.getProductsOfMarket(
        market: event.market.id!,
        category: event.category.id!,
      );
      either.fold(
        (failure) => emit(state.copyWith(state.products, ProductsStates.error)),
        (products) => emit(state.copyWith(products, ProductsStates.loaded)),
      );
    });
  }
}
