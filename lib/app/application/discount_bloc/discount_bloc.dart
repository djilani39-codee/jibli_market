import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../models/gift.dart';
import '../../../models/order.dart' as o;
import '../../infrastructure/repositories/discount_repository.dart';
import '../../../models/product_order.dart'as o;

part 'discount_event.dart';

part 'discount_state.dart';

// @injectable
class DiscountBloc extends Bloc<DiscountEvent, DiscountState> {
  final DiscountRepository _discountRepository;

  DiscountBloc(this._discountRepository)
      : super(DiscountState(
          hasDiscount: false,
          discountStates: DiscountStates.loading,
          points: 0,
        )) {
    on<OnPointsRequested>((event, emit) async {
      emit(state.copyWith(discountStates: DiscountStates.loading));
      final either = await _discountRepository.getPoints(event.orders);
      Reward? reward = await _discountRepository.getReward();
      either.fold(
        (failure) => emit(state.copyWith(
          discountStates: DiscountStates.error,
        )),
        (points) => emit(state.copyWith(
          discountStates: DiscountStates.loaded,
          hasDiscount: reward == null ? false : true,
          reward: reward,
          points: points,
        )),
      );
    });

    on<OnSaveDiscount>((event, emit) async {
      emit(state.copyWith(discountStates: DiscountStates.loading));
      final either = await _discountRepository.saveReward(
        event.reward,
        event.points,
      );
      either.fold(
        (failure) => emit(state.copyWith(discountStates: DiscountStates.error)),
        (reward) => emit(state.copyWith(
          discountStates: DiscountStates.loaded,
          reward: reward,
        )),
      );
    });
    on<OnRemoveDiscount>((event, emit) async {
      emit(state.copyWith(discountStates: DiscountStates.loading));
      final either = await _discountRepository.deleteReward();
      either.fold(
        (failure) => emit(state.copyWith(discountStates: DiscountStates.error)),
        (unit) => emit(state.copyWith(
          discountStates: DiscountStates.loaded,
          hasDiscount: false,
          reward: const Reward(),
        )),
      );
    });

    on<OnCheckDiscount>((event, emit) async {
      emit(state.copyWith(discountStates: DiscountStates.loading));
      final reward = await _discountRepository.getReward();
      if (reward == null) {
        emit(state.copyWith(
            discountStates: DiscountStates.loaded,
            reward: const Reward(),
            hasDiscount: false));
      } else {
        emit(state.copyWith(
            discountStates: DiscountStates.loaded,
            reward: reward,
            hasDiscount: true));
      }
    });
  }
}
