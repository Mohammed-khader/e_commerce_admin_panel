import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/core/theme/app_padding.dart';
import 'package:e_commerce_admin_panel/core/widgets/buttons/custom_buttons.dart';
import 'package:e_commerce_admin_panel/core/widgets/text_field/custom_text_field.dart';
import 'package:flutter/material.dart';
part '../widget/product_detalis_info_widget.dart';

class ProductDetalisView extends StatelessWidget {
  const ProductDetalisView({super.key, required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Product Detalis'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: _ProductInfoWidget(productDetails: product),
    );
  }
}
