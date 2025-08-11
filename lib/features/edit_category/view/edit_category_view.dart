import 'package:e_commerce_admin_panel/core/theme/app_padding.dart';
import 'package:e_commerce_admin_panel/core/widgets/buttons/custom_buttons.dart';
import 'package:e_commerce_admin_panel/core/widgets/dialog/custom_loding_dialog.dart';
import 'package:e_commerce_admin_panel/core/widgets/text_field/custom_text_field.dart';
import 'package:e_commerce_admin_panel/core/widgets/toast_message/toast_message.dart';
import 'package:e_commerce_admin_panel/features/add_category/view_model/add_category_cubit.dart';
import 'package:e_commerce_admin_panel/features/edit_category/view_model/edit_category_cubit.dart';
import 'package:e_commerce_admin_panel/features/edit_category/view_model/edit_category_states.dart';
import 'package:e_commerce_admin_panel/features/home/view_model/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part '../widget/edi_category_widget.dart';

class EditCategoryView extends StatelessWidget {
  const EditCategoryView({super.key, required this.categoryId});
  final String categoryId;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          EditCategoryCubit(categoryId)..getCategoryById(categoryId),
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: AppPadding.allpadding,
          child: BlocConsumer<EditCategoryCubit, EditCategoryStates>(
            listener: (context, state) {
              _stateHandler(context, state);
            },
            builder: (context, state) {
              return const _EdiCategoryWidget();
            },
          ),
        ),
      ),
    );
  }

  void _stateHandler(BuildContext context, EditCategoryStates state) {
    if (state is UpdateCategoryLoadingState) {
      CustomLoadingDialog.show(context);
    } else if (state is UpdateCategoryErrorState) {
      Navigator.pop(context);
      ToastMessage.showErrorMessage(
          context, ' Unexpected error: ${state.error}');
    } else if (state is UpdateCategorySuccessState) {
      Navigator.pop(context);
      Navigator.pop(context);
      ToastMessage.showSuccessMessage(
          context, ' category updated successfully ');
      context.read<CategoryCubit>().getAllCategories();
      context.read<HomeCubit>().getAllCategories();
    } else if (state is DeleteCategoryLoadingState) {
      CustomLoadingDialog.show(context);
    } else if (state is DeleteCategoryErrorState) {
      Navigator.pop(context);
      ToastMessage.showErrorMessage(
          context, ' Unexpected error: ${state.error}');
    } else if (state is DeleteCategorySuccessState) {
      Navigator.pop(context);
      Navigator.pop(context);
      ToastMessage.showSuccessMessage(
          context, ' category updated successfully ');
      context.read<CategoryCubit>().getAllCategories();
      context.read<HomeCubit>().getAllCategories();
    }
  }
}
