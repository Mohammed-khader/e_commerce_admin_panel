abstract class EditCategoryStates {}

class EditCategoryInitialState extends EditCategoryStates {}

class EditCategoryLoadingState extends EditCategoryStates {}

class EditCategoryErrorState extends EditCategoryStates {
  final String error;

  EditCategoryErrorState({required this.error});
}

class EditCategorySuccessState extends EditCategoryStates {}

class EditCategoryUpdateImageState extends EditCategoryStates {}

///////////////////////

class UpdateCategoryLoadingState extends EditCategoryStates {}

class UpdateCategoryErrorState extends EditCategoryStates {
  final String error;

  UpdateCategoryErrorState({required this.error});
}

class UpdateCategorySuccessState extends EditCategoryStates {}

///////////////////////

class DeleteCategoryLoadingState extends EditCategoryStates {}

class DeleteCategoryErrorState extends EditCategoryStates {
  final String error;

  DeleteCategoryErrorState({required this.error});
}

class DeleteCategorySuccessState extends EditCategoryStates {}
