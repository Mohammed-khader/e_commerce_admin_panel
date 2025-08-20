import 'dart:io';

import 'package:e_commerce_admin_panel/core/theme/app_padding.dart';
import 'package:e_commerce_admin_panel/core/widgets/buttons/custom_buttons.dart';
import 'package:e_commerce_admin_panel/core/widgets/dialog/custom_loding_dialog.dart';
import 'package:e_commerce_admin_panel/core/widgets/text_field/custom_text_field.dart';
import 'package:e_commerce_admin_panel/core/widgets/toast_message/toast_message.dart';
import 'package:e_commerce_admin_panel/features/add_category/view_model/add_category_cubit.dart';
import 'package:e_commerce_admin_panel/features/add_category/view_model/add_category_states.dart';
import 'package:e_commerce_admin_panel/features/edit_category/view/edit_category_view.dart';
import 'package:e_commerce_admin_panel/features/home/view_model/home_cubit.dart';
import 'package:e_commerce_admin_panel/features/product/view/product_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part '../widget/add_category_widget.dart';

class AddCategoryView extends StatelessWidget {
  const AddCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryCubit()..getAllCategories(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Add Category'),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: AppPadding.allpadding,
            child: BlocConsumer<CategoryCubit, CategoryState>(
              listener: (context, state) {
                _stateActionHandler(state, context);
              },
              builder: (context, state) {
                if (state is GetCategoryLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is GetCategoryErrorState) {
                  return Center(
                    child: Text((state.error)),
                  );
                } else {
                  return _AddCategoryWidget(
                      cubit: context.read<CategoryCubit>());
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  _stateActionHandler(CategoryState state, BuildContext context) {
    if (state is CategoryLoadingState) {
      CustomLoadingDialog.show(context);
    } else if (state is CategorySuccessState) {
      Navigator.pop(context);
      Navigator.pop(context);
      ToastMessage.showSuccessMessage(
          context, 'New category Added Successfully');
      context.read<HomeCubit>().getAllCategories();
    } else if (state is CategoryErrorState) {
      Navigator.pop(context);
      ToastMessage.showErrorMessage(context, state.error);
    }
  }
}
