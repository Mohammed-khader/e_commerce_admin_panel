import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:e_commerce_admin_panel/core/models/category/category_model.dart';
import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/core/usecases/category_usecase.dart';
import 'package:e_commerce_admin_panel/core/usecases/product_usecace.dart';

class HomeRepo {
  final _categoryUseCases = CategoryUseCase();
  final _productUseCases = ProductUsecase();
  Future<Either<String, List<CategoryResponseModel>>> getAllCategories() async {
    return await _categoryUseCases.getAllCategories();
  }

  Future<Either<String, String>> addProducts(
      String categoryID, ProductModel product, File productImage) async {
    return await _productUseCases.addProduct(categoryID, product, productImage);
  }
}
