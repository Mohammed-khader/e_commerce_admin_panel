import 'dart:async';
import 'dart:io';
import 'package:e_commerce_admin_panel/core/extensions/extension.dart';
import 'package:e_commerce_admin_panel/core/helper/image_picker_helper.dart';
import 'package:e_commerce_admin_panel/core/models/category/category_model.dart';
import 'package:e_commerce_admin_panel/core/widgets/toast_message/toast_message.dart';
import 'package:e_commerce_admin_panel/features/add_category/repo/category_repo.dart';
import 'package:e_commerce_admin_panel/features/add_category/view_model/add_category_states.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final _categor = CategoryRepo();
  CategoryCubit() : super(CategoryInitialState());
  final nameControler = TextEditingController();
  final formKey = GlobalKey<FormState>();
  List<CategoryResponseModel> category = [];
  XFile? image;
  Future<void> addCategories(BuildContext context) async {
    if (formKey.isValid()) {
      if (_checkImageIsSelected(context)) {
        return;
      }
      emit(CategoryLoadingState());
      final result = await _categor.addCategories(
          nameControler.text, File(image?.path ?? ''));
      result.fold((error) => emit(CategoryErrorState(error: error)),
          (_) => emit(CategorySuccessState()));
    }
  }

  Future<void> getAllCategories() async {
    emit(GetCategoryLoadingState());
    final result = await _categor.getAllCategories(category: []);
    result.fold(
      (error) => emit(GetCategoryErrorState(error: error)),
      (categories) {
        category = categories;
        emit(GetCategorySuccessState());
      },
    );
  }

  bool _checkImageIsSelected(BuildContext context) {
    if (image == null) {
      ToastMessage.showErrorMessage(context, 'Please Select Image');
      return true;
    } else {
      return false;
    }
  }

  selectedProductsImage() async {
    final selectedImage = await ImagePickerHelper.getImageFromGallery();
    if (selectedImage != null) {
      image = selectedImage;
      emit(CategoryUpdateState());
    }
  }

  void deleteImage() {
    image = null;
    emit(CategoryUpdateState());
  }
}
