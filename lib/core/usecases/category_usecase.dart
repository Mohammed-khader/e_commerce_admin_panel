import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:e_commerce_admin_panel/core/models/category/category_model.dart';
import 'package:e_commerce_admin_panel/core/models/category/update_caregory_request.dart';

class CategoryUseCase {
  Future<Either<String, List<CategoryResponseModel>>> getAllCategories() async {
    try {
      List<CategoryResponseModel> category = [];
      final result =
          await FirebaseFirestore.instance.collection('categories').get();
      for (var element in result.docs) {
        category.add(CategoryResponseModel.fromJson(element.data()));
      }
      return Right(category);
    } on FirebaseException catch (e) {
      return Left(e.message ?? ' Unexpected error: $e');
    }
  }

  Future<Either<String, CategoryResponseModel>> getCategoriesById(
    String categoryID,
  ) async {
    try {
      final result = await FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryID)
          .get();
      final category = CategoryResponseModel.fromJson(result.data() ?? {});
      return Right(category);
    } on FirebaseException catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> editCategories(
      String categoryID, UpdateCaregoryRequest updateCaregoryRequest) async {
    try {
      await FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryID)
          .update(updateCaregoryRequest.toJson());
      return const Right('The category has been successfully updated');
    } on FirebaseException catch (e) {
      return Left(e.message ?? ' Unexpected error: $e');
    }
  }

  Future<Either<String, String>> deleteCategories(String categoryID) async {
    try {
      await FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryID)
          .delete();
      return const Right('The category has been successfully deleted');
    } on FirebaseException catch (e) {
      return Left(e.message ?? ' Unexpected error: $e');
    }
  }

  Future<Either<String, String>> addCategories(
      CategoryResponseModel category) async {
    try {
      final categoryId =
          FirebaseFirestore.instance.collection('categories').doc().id;
      category.id = categoryId;
      await FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryId)
          .set(category.toJson());
      return const Right('category has been successfully Added');
    } on FirebaseException catch (e) {
      return Left(e.message ?? ' Unexpected error: $e');
    }
  }
}
