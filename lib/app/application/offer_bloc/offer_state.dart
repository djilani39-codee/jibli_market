part of 'offer_bloc.dart';

enum OfferStates {
  loading,
  loaded,
  error,
}

class OfferState {
  final OfferStates offerStates;
  final List<Offer> products;

  OfferState({
    required this.offerStates,
    required this.products,
  });

  OfferState copyWith({
    List<Offer>? products,
    OfferStates? offerStates,
  }) =>
      OfferState(
        offerStates: offerStates ?? this.offerStates,
        products: products ?? this.products,
      );
}
