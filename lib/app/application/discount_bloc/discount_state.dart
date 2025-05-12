part of 'discount_bloc.dart';

enum DiscountStates {
  loading,
  loaded,
  error,
}

class DiscountState {
  final DiscountStates discountStates;
  final int points;
  final bool hasDiscount;
  final Reward? reward;

  DiscountState({
    required this.discountStates,
    required this.points,
    required this.hasDiscount,
    this.reward,
  });

  DiscountState copyWith({
    int? points,
    DiscountStates? discountStates,
    bool? hasDiscount,
    Reward? reward,
  }) =>
      DiscountState(
        discountStates: discountStates ?? this.discountStates,
        points: points ?? this.points,
        hasDiscount: hasDiscount ?? this.hasDiscount,
        reward: reward ?? this.reward,
      );
}
