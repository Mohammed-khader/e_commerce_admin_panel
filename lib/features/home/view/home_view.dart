import 'dart:developer';
import 'dart:io';
import 'package:e_commerce_admin_panel/core/theme/app_padding.dart';
import 'package:e_commerce_admin_panel/core/widgets/buttons/custom_buttons.dart';
import 'package:e_commerce_admin_panel/core/widgets/dialog/custom_loding_dialog.dart';
import 'package:e_commerce_admin_panel/core/widgets/snakbar/custom_snakbar.dart';
import 'package:e_commerce_admin_panel/core/widgets/text_field/custom_text_field.dart';
import 'package:e_commerce_admin_panel/features/add_category/view/add_category_view.dart';
import 'package:e_commerce_admin_panel/features/home/view_model/home_cubit.dart';
import 'package:e_commerce_admin_panel/features/home/view_model/home_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part '../widget/home_view_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getAllCategories(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: const Text(
            'Home',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.white,
        body: BlocConsumer<HomeCubit, HomeStates>(
          buildWhen: (_, current) =>
              current is HomeLoadingState ||
              current is HomeSuccessState ||
              current is HomeUpdateImageState,
          listener: (context, state) {
            if (state is HomeAddProductLoadingState) {
              CustomLoadingDialog.show(context);
            } else if (state is HomeAddProductSuccessState) {
              Navigator.pop(context);
              CustomSnackbar.show(context, 'Product added successfully!',
                  color: Colors.green);
            } else if (state is HomeAddProductErrorState) {
              Navigator.pop(context);
              CustomSnackbar.show(context, state.error);
            }
          },
          builder: (context, state) {
            return const _HomeViewWidget();
          },
        ),
      ),
    );
  }
}
