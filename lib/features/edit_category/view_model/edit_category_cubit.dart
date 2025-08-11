import 'dart:io';
import 'package:e_commerce_admin_panel/core/extensions/extension.dart';
import 'package:e_commerce_admin_panel/core/helper/image_picker_helper.dart';
import 'package:e_commerce_admin_panel/core/models/category/category_model.dart';
import 'package:e_commerce_admin_panel/core/models/category/update_caregory_request.dart';
import 'package:e_commerce_admin_panel/features/edit_category/repo/edit_category_repo.dart';
import 'package:e_commerce_admin_panel/features/edit_category/view_model/edit_category_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditCategoryCubit extends Cubit<EditCategoryStates> {
  EditCategoryCubit(this.categoryID) : super(EditCategoryInitialState());
  final String categoryID;
  final _categoryRepo = EditCategoryRepo();
  final nameControler = TextEditingController();
  final formKey = GlobalKey<FormState>();
  File? image;
  CategoryResponseModel? categoryModel;

  Future<void> getCategoryById(String categoryID) async {
    emit(EditCategoryLoadingState());
    final result = await _categoryRepo.getCategoryById(categoryID);
    result.fold(
      (error) => emit(EditCategoryErrorState(error: error)),
      (category) {
        nameControler.text = category.name ?? '';
        categoryModel = category;
        emit(EditCategorySuccessState());
      },
    );
  }

  Future<void> editCategory() async {
    if (formKey.isValid()) {
      emit(UpdateCategoryLoadingState());
      final result = await _categoryRepo.editCategory(
        categoryID: categoryID,
        updateCaregoryRequest: UpdateCaregoryRequest(
          name: nameControler.text,
          image: categoryModel?.image ?? '',
        ),
        newImage: image,
      );
      result.fold(
        (error) => emit(UpdateCategoryErrorState(error: error)),
        (_) => emit(UpdateCategorySuccessState()),
      );
    }
  }

  Future<void> deleteCategory() async {
    emit(DeleteCategoryLoadingState());
    final result = await _categoryRepo.deleteCategories(categoryID);
    result.fold(
      (error) => emit(DeleteCategoryErrorState(error: error)),
      (_) => emit(DeleteCategorySuccessState()),
    );
  }

  Future<void> selectedCategoryImage() async {
    final selectedImage = await ImagePickerHelper.getImageFromGallery();
    if (selectedImage != null) {
      image = File(selectedImage.path);
      emit(EditCategoryUpdateImageState());
    }
  }

  void deleteImage() {
    image = null;
    emit(EditCategoryUpdateImageState());
  }
}
