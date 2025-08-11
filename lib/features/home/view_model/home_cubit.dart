import 'dart:io';

import 'package:e_commerce_admin_panel/core/extensions/extension.dart';
import 'package:e_commerce_admin_panel/core/helper/image_picker_helper.dart';
import 'package:e_commerce_admin_panel/core/models/category/category_model.dart';
import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/core/widgets/toast_message/toast_message.dart';
import 'package:e_commerce_admin_panel/features/home/repo/home_repo.dart';
import 'package:e_commerce_admin_panel/features/home/view_model/home_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class HomeCubit extends Cubit<HomeStates> {
  final _homeRepo = HomeRepo();
  HomeCubit() : super(HomeInitialState());
  List<CategoryResponseModel> categoryModel = [];
  final categoryIDControler = TextEditingController();
  final nameControler = TextEditingController();
  final descriptionControler = TextEditingController();
  final priceControler = TextEditingController();
  final formKey = GlobalKey<FormState>();
  XFile? image;

  Future<void> getAllCategories() async {
    emit(HomeLoadingState());
    final result = await _homeRepo.getAllCategories();
    result.fold(
      (error) => emit(HomeErrorState(error: error)),
      (category) {
        categoryModel = category;
        emit(HomeSuccessState());
      },
    );
  }

  selectedProductsImage() async {
    final selectedImage = await ImagePickerHelper.getImageFromGallery();
    if (selectedImage != null) {
      image = selectedImage;
      emit(HomeUpdateImageState());
    }
  }

  void deleteImage() {
    image = null;
    emit(HomeUpdateImageState());
  }

  addProduct(BuildContext context) {
    if (_checkCategoryIsSelected(context)) {
      if (_checkImageIsSelected(context)) {
        if (formKey.isValid()) {
          _addProductRequest();
        }
      }
    }
  }

  Future<void> _addProductRequest() async {
    emit(HomeAddProductLoadingState());
    final result = await _homeRepo.addProducts(
      categoryIDControler.text,
      ProductModel(
        name: nameControler.text,
        image: image?.path ?? '',
        description: descriptionControler.text,
        price: double.parse(priceControler.text),
      ),
      File(image?.path ?? ''),
    );
    result.fold(
      (error) => emit(HomeAddProductErrorState(error: error)),
      (_) => emit(HomeAddProductSuccessState()),
    );
  }

  bool _checkImageIsSelected(BuildContext context) {
    if (image == null) {
      ToastMessage.showErrorMessage(context, 'Please Select Image');
      return false;
    } else {
      return true;
    }
  }

  bool _checkCategoryIsSelected(BuildContext context) {
    if (categoryIDControler.text.isNotEmpty) {
      return true;
    } else {
      ToastMessage.showErrorMessage(context, 'Please Select Category');
      return false;
    }
  }
}
