import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/features/product/repo/product_repo.dart';
import 'package:e_commerce_admin_panel/features/product/view_model/product_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCubit extends Cubit<ProductStates> {
  ProductCubit(this.categoryID) : super(ProductInitialState());
  final _productRepo = ProductRepo();
  final String categoryID;
  List<ProductModel> product = [];
  Future<void> getProductBYCatedoryID() async {
    emit(ProductLoadingState());
    final result = await _productRepo.getProductBYCatedoryID(categoryID);
    result.fold((error) => emit(ProductErrorState(error: error)), (product) {
      this.product = product;
      emit(ProductSuccessState());
    });
  }
}
