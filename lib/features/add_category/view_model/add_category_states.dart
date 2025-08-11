abstract class CategoryState {}

class CategoryInitialState extends CategoryState {}

class CategoryLoadingState extends CategoryState {}

class CategorySuccessState extends CategoryState {}

class CategoryUpdateState extends CategoryState {}

class CategoryErrorState extends CategoryState {
  final String error;

  CategoryErrorState({required this.error});
}

class GetCategoryLoadingState extends CategoryState {}

class GetCategorySuccessState extends CategoryState {}

class GetCategoryUpdateState extends CategoryState {}

class GetCategoryErrorState extends CategoryState {
  final String error;

  GetCategoryErrorState({required this.error});
}
