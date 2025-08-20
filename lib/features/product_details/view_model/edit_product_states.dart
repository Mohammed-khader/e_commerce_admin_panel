abstract class EditProductStates {}

class EditProductInitialState extends EditProductStates {}

class EditProductLoadingState extends EditProductStates {}

class EditProductErrorState extends EditProductStates {
  final String error;

  EditProductErrorState({required this.error});
}

class EditProductSuccessState extends EditProductStates {}

class EditProductUpdateImageState extends EditProductStates {}

///////////////////////////////////////////////

class DeleteProductLoadingState extends EditProductStates {}

class DeleteProductErrorState extends EditProductStates {
  final String error;

  DeleteProductErrorState({required this.error});
}

class DeleteProductSuccessState extends EditProductStates {}
///////////////////////////////////////////////

class GetProductLoadingState extends EditProductStates {}

class GetProductErrorState extends EditProductStates {
  final String error;

  GetProductErrorState({required this.error});
}

class GetProductSuccessState extends EditProductStates {}
