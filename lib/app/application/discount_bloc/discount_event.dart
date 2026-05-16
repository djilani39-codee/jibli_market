part of 'discount_bloc.dart';

abstract class DiscountEvent {}

class OnRequestDiscount extends DiscountEvent {}

class OnPointsRequested extends DiscountEvent {
  final List<o.OrderM> orders;

  OnPointsRequested(this.orders);
}

class OnSaveDiscount extends DiscountEvent {
  final Reward reward;
  final int points;

  OnSaveDiscount(
    this.reward,
    this.points,
  );
}

class OnCheckDiscount extends DiscountEvent {}

class OnRemoveDiscount extends DiscountEvent {}
