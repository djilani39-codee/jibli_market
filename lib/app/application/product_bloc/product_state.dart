part of 'product_bloc.dart';

enum ProductsStates {
  loading,
  loaded,
  error,
}

class ProductState {
  final List<Offer> products;
  final ProductsStates state;

  ProductState(
    this.products,
    this.state,
  );

  ProductState copyWith(List<Offer>? products, ProductsStates? state) {
    return ProductState(
      products ?? this.products,
      state ?? this.state,
    );
  }
}
