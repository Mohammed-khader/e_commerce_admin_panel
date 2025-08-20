import 'package:e_commerce_admin_panel/core/models/products/product_model.dart';
import 'package:e_commerce_admin_panel/core/theme/app_colors.dart';
import 'package:e_commerce_admin_panel/core/theme/app_padding.dart';
import 'package:e_commerce_admin_panel/core/widgets/buttons/custom_buttons.dart';
import 'package:e_commerce_admin_panel/features/product/view_model/product_cubit.dart';
import 'package:e_commerce_admin_panel/features/product/view_model/product_states.dart';
import 'package:e_commerce_admin_panel/features/product_details/view/product_detalis_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
part '../widget/product_item_widget.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key, required this.caregoryId});
  final String caregoryId;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCubit(caregoryId)..getProductBYCatedoryID(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Products'),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: BlocBuilder<ProductCubit, ProductStates>(
          builder: (context, state) {
            final cubit = context.read<ProductCubit>();
            return Padding(
              padding: AppPadding.verticalpadding,
              child: ListView.separated(
                separatorBuilder: (context, index) => const SizedBox(height: 5),
                itemCount: cubit.product.length,
                itemBuilder: (context, index) {
                  return _ProductItemWidget(
                    product: cubit.product[index],
                    categoryID: caregoryId, cubit: cubit,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
