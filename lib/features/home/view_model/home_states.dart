abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class HomeLoadingState extends HomeStates {}

class HomeErrorState extends HomeStates {
  final String error;

  HomeErrorState({required this.error});
}

class HomeSuccessState extends HomeStates {}

class HomeUpdateImageState extends HomeStates {}

class HomeAddProductLoadingState extends HomeStates {}

class HomeAddProductErrorState extends HomeStates {
  final String error;

  HomeAddProductErrorState({required this.error});
}

class HomeAddProductSuccessState extends HomeStates {}
