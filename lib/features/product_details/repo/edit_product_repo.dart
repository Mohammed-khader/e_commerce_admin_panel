import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:e_commerce_admin_panel/core/models/products/update_product_model.dart';
import 'package:e_commerce_admin_panel/core/services/upload_image_service.dart';
import 'package:e_commerce_admin_panel/core/usecases/product_usecace.dart';

class EditProductRepo {
  final _editProduct = ProductUsecase();

  Future<Either<String, String>> updateProduct(
      {required String categoryID,
      required String productID,
      required UpdateProductModel product,
      File? newImage}) async {
    product.image = newImage != null
        ? await UploadImageService.uploadImage(newImage)
        : product.image;
    // Update new Image.
    return await _editProduct.updateProduct(
      categoryID,
      productID,
      product,
    );
  }

  Future<Either<String, String>> deleteProduct(
    String categoryID,
    String productID,
  ) async {
    return await _editProduct.deleteProduct(categoryID, productID);
  }
}
