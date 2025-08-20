part of '../view/add_category_view.dart';

class _AddCategoryWidget extends StatelessWidget {
  const _AddCategoryWidget({this.cubit});
  final dynamic cubit;
  @override
  Widget build(BuildContext context) {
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
                          ? const Icon(Icons.add_a_photo_outlined, size: 80)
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
                          caregoryId: cubit.category[index].id.toString()),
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
                                  builder: (context) => BlocProvider.value(
                                    value: newContext.read<HomeCubit>(),
                                    child: BlocProvider.value(
                                      value: newContext.read<CategoryCubit>(),
                                      child: EditCategoryView(
                                        categoryId:
                                            cubit.category[index].id.toString(),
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
}
