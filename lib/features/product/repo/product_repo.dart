import 'package:dartz/dartz.dart';
import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/core/usecases/product_usecace.dart';

class ProductRepo {
  final _productUsecase = ProductUsecase();
  Future<Either<String, List<ProductModel>>> getProductBYCatedoryID(
      String categoryID) async {
    return await _productUsecase.getProductBYCatedoryID(categoryID);
  }
}
