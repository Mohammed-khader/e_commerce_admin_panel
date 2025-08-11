abstract class ProductStates {}

class ProductInitialState extends ProductStates {}

class ProductLoadingState extends ProductStates {}

class ProductErrorState extends ProductStates {
  final String error;

  ProductErrorState({required this.error});
}

class ProductSuccessState extends ProductStates {}
