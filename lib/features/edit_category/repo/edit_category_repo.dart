import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:e_commerce_admin_panel/core/models/category/category_model.dart';
import 'package:e_commerce_admin_panel/core/models/category/update_caregory_request.dart';
import 'package:e_commerce_admin_panel/core/services/upload_image_service.dart';
import 'package:e_commerce_admin_panel/core/usecases/category_usecase.dart';

class EditCategoryRepo {
  final _categoryUseCase = CategoryUseCase();

  Future<Either<String, String>> editCategory({
    required String categoryID,
    required UpdateCaregoryRequest updateCaregoryRequest,
    File? newImage,
  }) async {
    updateCaregoryRequest.image = newImage != null
        ? await UploadImageService.uploadImage(newImage)
        : updateCaregoryRequest.image;
    // Update new Image.
    return await _categoryUseCase.editCategories(
      categoryID,
      updateCaregoryRequest,
    );
  }

  Future<Either<String, String>> deleteCategories(String categoryID) async {
    return await _categoryUseCase.deleteCategories(categoryID);
  }

  Future<Either<String, CategoryResponseModel>> getCategoryById(
      String categoryID) async {
    return await _categoryUseCase.getCategoriesById(categoryID);
  }
}
