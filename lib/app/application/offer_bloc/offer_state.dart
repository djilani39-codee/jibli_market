part of 'offer_bloc.dart';

enum OfferStates {
  loading,
  loaded,
  error,
}

class OfferState {
  final OfferStates offerStates;
  final List<Product> products;

  OfferState({
    required this.offerStates,
    required this.products,
  });

  OfferState copyWith({
    List<Product>? products,
    OfferStates? offerStates,
  }) =>
      OfferState(
        offerStates: offerStates ?? this.offerStates,
        products: products ?? this.products,
      );
}
