part of '../view/edit_category_view.dart';

class _EdiCategoryWidget extends StatelessWidget {
  const _EdiCategoryWidget();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditCategoryCubit, EditCategoryStates>(
      builder: (context, state) {
        final cubit = context.read<EditCategoryCubit>();
        return Form(
          key: cubit.formKey,
          child: Column(
            children: [
              const SizedBox(height: 40),
              CustomTextField(
                controller: cubit.nameControler,
                label: 'Category Name',
                maxLength: 15,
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
                              ? (cubit.categoryModel?.image != null &&
                                      cubit.categoryModel!.image!.isNotEmpty
                                  ? Image.network(
                                      cubit.categoryModel!.image!,
                                    )
                                  : const CustomLoadingDialog())
                              : Image.file(cubit.image!),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              CustomButtons(
                color: Colors.black,
                text: 'Update Category',
                onTap: () {
                  cubit.editCategory();
                },
              ),
              const SizedBox(height: 20),
              CustomButtons(
                color: Colors.red,
                text: 'Delete Category',
                onTap: () {
                  cubit.deleteCategory();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
