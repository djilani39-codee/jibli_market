part of 'category_bloc.dart';

enum CategoryStates {
  loading,
  loaded,
  error,
}

class CategoryState {
  final List<Category> categories;
  final CategoryStates state;

  CategoryState(
    this.categories,
    this.state,
  );

  CategoryState copyWith(List<Category>? categories, CategoryStates? state) {
    return CategoryState(
      categories ?? this.categories,
      state ?? this.state,
    );
  }
}
