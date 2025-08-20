import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/core/models/products/update_product_model.dart';
import 'package:e_commerce_admin_panel/core/services/upload_image_service.dart';

class ProductUsecase {
  Future<Either<String, String>> addProduct(
      String categoryID, ProductModel product, File productImage) async {
    try {
      final image = await UploadImageService.uploadImage(productImage);
      if (image != null) {
        product.image = image;
      } else {
        return const Left('Failed to upload product image');
      }
      final productID = FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryID)
          .collection('products')
          .doc()
          .id;
      product.id = productID;
      await FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryID)
          .collection('products')
          .doc(productID)
          .set(product.toJson());

      return const Right('The Products has been successfully Added');
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }

  Future<Either<String, List<ProductModel>>> getProductBYCatedoryID(
      String categoryID) async {
    try {
      List<ProductModel> productModel = [];
      final result = await FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryID)
          .collection('products')
          .get();
      for (var element in result.docs) {
        productModel.add(ProductModel.fromJson(element.data()));
      }
      return Right(productModel);
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }

  Future<Either<String, String>> updateProduct(
      String categoryID, String productID, UpdateProductModel product) async {
    try {
      FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryID)
          .collection('products')
          .doc(productID)
          .update(product.toJson());
      return const Right('The Product has been successfully updated');
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }

  Future<Either<String, String>> deleteProduct(
      String categoryID, String productID) async {
    try {
      FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryID)
          .collection('products')
          .doc(productID)
          .delete();
      return const Right('The Product has been successfully Deleted');
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }
}
