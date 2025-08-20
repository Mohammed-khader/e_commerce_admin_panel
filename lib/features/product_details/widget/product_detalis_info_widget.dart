part of '../view/product_detalis_view.dart';

class _ProductInfoWidget extends StatelessWidget {
  const _ProductInfoWidget({
    required this.productDetails,
    required this.categoryID,
  });
  final ProductModel productDetails;
  final String categoryID;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.allpadding,
      child: BlocConsumer<EditProductCubut, EditProductStates>(
        listener: (context, state) {
          _stateHandler(context, state);
        },
        builder: (context, state) {
          final cubit = context.read<EditProductCubut>();
          return Form(
            key: cubit.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: imageWiget(context)),
                const SizedBox(height: 10),
                CustomTextField(
                  label: 'Name',
                  controller: cubit.nameControler,
                  validator: (username) {
                    if (username?.isEmpty ?? true) {
                      return "Please enter a name";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  label: 'Description',
                  controller: cubit.descriptionControler,
                  validator: (description) {
                    if (description?.isEmpty ?? true) {
                      return "Please enter a Description";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  label: 'Price',
                  keyboardType: TextInputType.number,
                  controller: cubit.priceControler,
                  validator: (price) {
                    if (price?.isEmpty ?? true) {
                      return "Please enter a Price";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                CustomButtons(
                  text: 'Update Product',
                  onTap: () {
                    cubit.updateProduct(context);
                  },
                ),
                const SizedBox(height: 15),
                CustomButtons(
                  color: Colors.red,
                  text: 'Delete Product',
                  onTap: () {
                    cubit.deleteProduct();
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _stateHandler(BuildContext context, EditProductStates state) {
    if (state is EditProductLoadingState) {
      CustomLoadingDialog.show(context);
    } else if (state is EditProductErrorState) {
      Navigator.pop(context);
      ToastMessage.showErrorMessage(
          context, ' Unexpected error: ${state.error}');
    } else if (state is EditProductSuccessState) {
      Navigator.pop(context);
      Navigator.pop(context);
      ToastMessage.showSuccessMessage(
          context, ' Product updated successfully ');
      context.read<ProductCubit>().getProductBYCatedoryID();
    } else if (state is DeleteProductLoadingState) {
      CustomLoadingDialog.show(context);
    } else if (state is DeleteProductErrorState) {
      Navigator.pop(context);
      ToastMessage.showErrorMessage(
          context, ' Unexpected error: ${state.error}');
    } else if (state is DeleteProductSuccessState) {
      Navigator.pop(context);
      Navigator.pop(context);

      ToastMessage.showSuccessMessage(context, ' Product Delete successfully ');
      context.read<ProductCubit>().getProductBYCatedoryID();
    }
  }

  Widget imageWiget(BuildContext context) {
    final cubit = context.read<EditProductCubut>();
    return Material(
      elevation: 5,
      child: Container(
        width: 200,
        height: 200,
        color: Colors.white,
        child: Stack(
          children: [
            if (cubit.image != null)
              CloseButton(
                color: Colors.red,
                onPressed: () {
                  cubit.deleteImage();
                },
              ),
            Center(
              child: InkWell(
                onTap: () async {
                  cubit.selectedCategoryImage();
                },
                child: cubit.image == null
                    ? (cubit.product.image != null &&
                            cubit.product.image!.isNotEmpty
                        ? Image.network(
                            cubit.product.image!,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image,
                                    size: 50, color: Colors.grey),
                          )
                        : const Icon(Icons.image_not_supported,
                            size: 80, color: Colors.grey))
                    : Image.file(cubit.image!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
