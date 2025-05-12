part of 'product_bloc.dart';

abstract class ProductEvent {}

class OnFetchProductsRequested extends ProductEvent {
  final Category category;
  final Market market;

  OnFetchProductsRequested(
    this.category,
    this.market,
  );
}
