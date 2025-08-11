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
                  final cubit = context.read<CategoryCubit>();

                  return Form(
                    key: cubit.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        CustomTextField(
                          controller: cubit.nameControler,
                          label: 'Category Name',
                          keyboardType: TextInputType.name,
                          validator: (username) {
                            if (username?.isEmpty ?? true) {
                              return "Please enter a name";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 40),
                        Material(
                          elevation: 5,
                          child: Container(
                            width: 200,
                            height: 200,
                            color: Colors.white,
                            child: Stack(
                              children: [
                                CloseButton(
                                  color: Colors.red,
                                  onPressed: () {
                                    cubit.deleteImage();
                                  },
                                ),
                                Center(
                                  child: InkWell(
                                    onTap: () async {
                                      cubit.selectedProductsImage();
                                    },
                                    child: cubit.image == null
                                        ? const Icon(Icons.add_a_photo_outlined,
                                            size: 80)
                                        : Image.file(
                                            File(cubit.image!.path),
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        CustomButtons(
                          color: Colors.black,
                          text: 'Set Category',
                          onTap: () {
                            cubit.addCategories(context);
                          },
                        ),
                        const SizedBox(height: 40),
                        ...List.generate(cubit.category.length, (index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductView(
                                        caregoryId: cubit.category[index].id
                                            .toString()),
                                  ),
                                );
                              },
                              child: Material(
                                elevation: 4,
                                child: Row(
                                  children: [
                                    Image.network(
                                      cubit.category[index].image.toString(),
                                      width: 100,
                                      height: 100,
                                    ),
                                    const SizedBox(width: 30),
                                    Text(cubit.category[index].name.toString()),
                                    const Spacer(),
                                    Builder(
                                      builder: (newContext) {
                                        return CustomButtons(
                                          width: 70,
                                          color: Colors.black,
                                          text: 'Edit',
                                          onTap: () {
                                            Navigator.push(
                                              newContext,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    BlocProvider.value(
                                                  value: newContext
                                                      .read<HomeCubit>(),
                                                  child: BlocProvider.value(
                                                    value: newContext
                                                        .read<CategoryCubit>(),
                                                    child: EditCategoryView(
                                                      categoryId: cubit
                                                          .category[index].id
                                                          .toString(),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    const SizedBox(width: 10),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
