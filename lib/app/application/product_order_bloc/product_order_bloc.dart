import 'package:flutter_bloc/flutter_bloc.dart';

import '../../infrastructure/models/option.dart';
import '../../infrastructure/models/product.dart';

part 'product_order_event.dart';

part 'product_order_state.dart';

class ProductOrderBloc extends Bloc<ProductOrderEvent, ProductOrderState> {
  final Product product;

  ProductOrderBloc(this.product)
      : super(ProductOrderState(
          quantity: 1.0,
          price: product.discountPrice ?? product.price!,
          options: [],
          optionsPrice: 0.0,
        )) {
    on<OnQuantityChanged>((event, emit) {
      emit(state.copyWith(
        quantity: event.quantity,
        price: product.discountPrice ?? product.price!,
        optionsPrice: _optionPrice(
          state.options,
        ),
      ));
    });
    on<OnOptionAdded>((event, emit) {
      emit(state.copyWith(
        options: state.options,
        price: product.discountPrice ?? product.price!,
        optionsPrice: _optionPrice(
          state.options,
        ),
      ));
    });
    on<OnOptionRemoved>((event, emit) {
      var index = state.options
          .indexWhere((element) => element.id! == event.option.id!);
      state.options.removeAt(index);
      emit(state.copyWith(
        options: state.options,
        price: product.discountPrice ?? product.price!,
        optionsPrice: _optionPrice(
          state.options,
        ),
      ));
    });
    on<OnProductOrderUpdated>((event, emit) {
      emit(state.copyWith(
        options: event.options,
        quantity: event.quantity,
        price: product.discountPrice ?? product.price!,
        optionsPrice: _optionPrice(
          state.options,
        ),
      ));
    });
  }

  bool isOptionSelected(Option option) {
    var value = state.options.indexWhere((element) => element.id! == option.id);
    if (value == -1) {
      return false;
    } else {
      return true;
    }
  }

  double _optionPrice(List<Option> options) {
    var optionsPrice = 0.0;
    for (var i = 0; i < options.length; i++) {
      optionsPrice = optionsPrice + options[i].price!;
    }

    return optionsPrice;
  }
}
