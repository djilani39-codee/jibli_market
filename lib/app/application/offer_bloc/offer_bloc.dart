import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../infrastructure/models/product.dart';
import '../../infrastructure/repositories/product_repository.dart';

part 'offer_event.dart';

part 'offer_state.dart';

@injectable
class OfferBloc extends Bloc<OfferEvent, OfferState> {
  final ProductRepository _productRepository;

  OfferBloc(this._productRepository)
      : super(OfferState(
          offerStates: OfferStates.loading,
          products: [],
        )) {
    on<GetAllOffers>((event, emit) async {
      final either = await _productRepository.getOffersList();
      either.fold(
        (failure) => emit(state.copyWith(offerStates: OfferStates.error)),
        (products) => emit(state.copyWith(
            offerStates: OfferStates.loaded, products: products)),
      );
    });
  }
}
