part of 'category_bloc.dart';

abstract class CategoryEvent {}

class OnFetchCategoriesRequested extends CategoryEvent {
  final Market market;

  OnFetchCategoriesRequested(this.market);
}
