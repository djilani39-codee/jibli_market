import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/gift.dart';
import '../../../models/option.dart';
import '../../../models/product.dart';
import '../../../models/product_order.dart';

part 'cart_event.dart';
part 'cart_state.dart';

// class CartBloc extends Bloc<CartEvent, CartState> {
//   CartBloc()
//       : super(CartState(
//           cartState: CartStates.initial,
//           products: [],
//           totalCartPrice: 0,
//         )) {
//     on<OnProductOrderAddRequested>(
//         (event, emit) => _onProductOrderAddedRequested(event, emit));
//     on<OnProductOrderRemoveRequested>(
//         (event, emit) => _onProductOrderRemoveRequested(event, emit));
//     on<OnCartUpdated>((event, emit) => _onCartUpdated(event, emit));
//     on<OnInitializeCart>((event, emit) => _onCartInitialized(event, emit));
//   }

  // void _onCartInitialized(OnInitializeCart event, Emitter emit) {
  //   emit(state.copyWith(
  //     cartState: CartStates.initial,
  //     products: [],
  //     totalCartPrice: 0,
  //   ));
  // }
  //
  // void _onProductOrderAddedRequested(
  //     OnProductOrderAddRequested event, Emitter emit) {
  //   checkCart(event.product);
  //   ProductOrder productOrder = ProductOrder(
  //     quantity: event.quantity.toDouble(),
  //     product: event.product,
  //     price: (event.product.discountPrice ?? event.product.price!).toDouble(),
  //     options: event.options,
  //   );
  //   state.products.add(productOrder);
  //   emit(state.copyWith(
  //     cartState: CartStates.updated,
  //     totalCartPrice: getTotalCartPrice(event.reward),
  //   ));
  // }
  //
  // void checkCart(Offer product) {
  //   if (state.products.isNotEmpty) {
  //     if (state.products.first.product!.market!.id! != product.market!.id!) {
  //       state.products.clear();
  //     }
  //   }
  // }
  //
  // void _onProductOrderRemoveRequested(
  //     OnProductOrderRemoveRequested event, Emitter emit) {
  //   state.products
  //       .removeWhere((element) => element.product!.id! == event.product.id!);
  //   emit(state.copyWith(
  //     cartState: CartStates.updated,
  //     totalCartPrice: getTotalCartPrice(event.reward),
  //   ));
  // }
  //
  // void _onCartUpdated(OnCartUpdated event, Emitter emit) {
  //   if (isProductInCart(event.product)) {
  //     state.products
  //         .removeWhere((element) => element.product!.id! == event.product.id!);
  //   }
  //   ProductOrder productOrder = ProductOrder(
  //     quantity: event.quantity?.toDouble(),
  //     product: event.product,
  //     price:
  //         (event.product.discountPrice ?? event.product.price!).toDouble(),
  //     options: event.options,
  //   );
  //   state.products.add(productOrder);
  //   emit(state.copyWith(
  //     cartState: CartStates.updated,
  //     totalCartPrice: getTotalCartPrice(event.reward),
  //   ));
  // }
  //
  // bool isProductInCart(Offer product) {
  //   int index = state.products
  //       .indexWhere((element) => element.product!.id! == product.id!);
  //   if (index == -1) {
  //     return false;
  //   } else {
  //     return true;
  //   }
  // }
  //
  // int getTotalCartPrice(Reward? reward) {
  //   var products = state.products;
  //
  //   var totalProducts = 0;
  //   var totalOptions = 0;
  //
  //   for (var i = 0; i < products.length; i++) {
  //     var productOder = products[i];
  //     totalProducts =
  //         totalProducts + (productOder.price! * productOder.quantity!).toInt();
  //     totalOptions = totalOptions +
  //         (optionsPrice(productOder.options!) * productOder.quantity!).toInt();
  //   }
  //
  //   if (reward != null &&
  //       reward.value != null &&
  //       reward.value! > 0 &&
  //       reward.type == RewardType.discount) {
  //     if (totalProducts < reward.value!) {
  //       totalProducts = 0;
  //     } else {
  //       totalProducts = totalProducts - reward.value!;
  //     }
  //   }
  //
  //   return (totalProducts.abs() + totalOptions);
  // }
  //
  // int optionsPrice(
  //   List<Option> options,
  // ) {
  //   int optionsPrice = 0;
  //   for (var i = 0; i < options.length; i++) {
  //     optionsPrice = (optionsPrice + options[i].price!.toInt()) as int;
  //   }
  //
  //   return optionsPrice;
  // }
  //
  // ProductOrder productOrder(Offer product) => state.products
  //     .singleWhere((element) => element.product!.id! == product.id!);
// }
