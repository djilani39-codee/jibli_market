part of 'cart_bloc.dart';

enum CartStates {
  initial,
  updated,
  error,
}

class CartState {
  final CartStates cartState;
  final List<ProductOrder> products;
  final int totalCartPrice;


  CartState({
    required this.cartState,
    required this.products,
    required this.totalCartPrice,

  });

  CartState copyWith({
    CartStates? cartState,
    List<ProductOrder>? products,
    int? totalCartPrice,
    Reward? reward,
  }) =>
      CartState(
        cartState: cartState ?? this.cartState,
        products: products ?? this.products,
        totalCartPrice: totalCartPrice ?? this.totalCartPrice,
      );
}
