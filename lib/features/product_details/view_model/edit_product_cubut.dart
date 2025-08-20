import 'dart:io';

import 'package:e_commerce_admin_panel/core/extensions/extension.dart';
import 'package:e_commerce_admin_panel/core/helper/image_picker_helper.dart';
import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/core/models/products/update_product_model.dart';
import 'package:e_commerce_admin_panel/core/widgets/toast_message/toast_message.dart';
import 'package:e_commerce_admin_panel/features/product_details/repo/edit_product_repo.dart';
import 'package:e_commerce_admin_panel/features/product_details/view_model/edit_product_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProductCubut extends Cubit<EditProductStates> {
  EditProductCubut(
    this.categoryID,
    this.product,
  ) : super(EditProductInitialState());
  final _editProductRpo = EditProductRepo();
  final nameControler = TextEditingController();
  final descriptionControler = TextEditingController();
  final priceControler = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final String categoryID;
  final ProductModel product;
  File? image;
  void getInitialData() {
    nameControler.text = product.name;
    descriptionControler.text = product.description;
    priceControler.text = product.price.toString();
  }

  Future<void> updateProduct(BuildContext context) async {
    if (formKey.isValid()) {
      if (_checkImageIsSelected(context)) {
        return;
      }
      emit(EditProductLoadingState());
      final result = await _editProductRpo.updateProduct(
        categoryID: categoryID,
        newImage: image,
        productID: product.id ?? '',
        product: UpdateProductModel(
            name: nameControler.text,
            description: descriptionControler.text,
            price: double.parse(priceControler.text)),
      );
      result.fold(
        (error) => emit(EditProductErrorState(error: error)),
        (_) => emit(EditProductSuccessState()),
      );
    }
  }

  Future<void> deleteProduct() async {
    emit(DeleteProductLoadingState());
    final result =
        await _editProductRpo.deleteProduct(categoryID, product.id ?? '');
    result.fold(
      (error) => emit(DeleteProductErrorState(error: error)),
      (_) => emit(DeleteProductSuccessState()),
    );
  }

  Future<void> selectedCategoryImage() async {
    final selectedImage = await ImagePickerHelper.getImageFromGallery();
    if (selectedImage != null) {
      image = File(selectedImage.path);
      emit(EditProductUpdateImageState());
    }
  }

  void deleteImage() {
    image = null;
    emit(EditProductUpdateImageState());
  }

  bool _checkImageIsSelected(BuildContext context) {
    if (image == null) {
      ToastMessage.showErrorMessage(context, 'Please Select Image');
      return true;
    } else {
      return false;
    }
  }
}
