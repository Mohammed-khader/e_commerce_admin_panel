import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:e_commerce_admin_panel/core/models/category/category_model.dart';
import 'package:e_commerce_admin_panel/core/services/upload_image_service.dart';
import 'package:e_commerce_admin_panel/core/usecases/category_usecase.dart';

class CategoryRepo {
  final _categoryUsecases = CategoryUseCase();

  Future<Either<String, String>> addCategories(
      String categoryName, File image) async {
    try {
      final imagePath = await UploadImageService.uploadImage(image);

      if (imagePath == null) {
        return const Left('Error uploading image.');
      }

      final category = CategoryResponseModel(
        name: categoryName,
        image: imagePath,
      );

      await _categoryUsecases.addCategories(category);

      return const Right('Category added successfully.');
    } catch (e) {
      return Left('An error occurred: ${e.toString()}');
    }
  }

  Future<Either<String, List<CategoryResponseModel>>> getAllCategories(
      {required List<CategoryResponseModel> category}) async {
    return await _categoryUsecases.getAllCategories();
  }
}
