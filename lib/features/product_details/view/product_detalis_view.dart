import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/core/theme/app_padding.dart';
import 'package:e_commerce_admin_panel/core/widgets/buttons/custom_buttons.dart';
import 'package:e_commerce_admin_panel/core/widgets/dialog/custom_loding_dialog.dart';
import 'package:e_commerce_admin_panel/core/widgets/text_field/custom_text_field.dart';
import 'package:e_commerce_admin_panel/core/widgets/toast_message/toast_message.dart';
import 'package:e_commerce_admin_panel/features/product/view_model/product_cubit.dart';
import 'package:e_commerce_admin_panel/features/product_details/view_model/edit_product_cubut.dart';
import 'package:e_commerce_admin_panel/features/product_details/view_model/edit_product_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part '../widget/product_detalis_info_widget.dart';

class ProductDetalisView extends StatelessWidget {
  const ProductDetalisView(
      {super.key, required this.product, required this.categoryID});
  final ProductModel product;
  final String categoryID;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          EditProductCubut(categoryID, product)..getInitialData(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Product Detalis'),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: _ProductInfoWidget(
          productDetails: product,
          categoryID: categoryID,
        ),
      ),
    );
  }
}
