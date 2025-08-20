part of '../view/home_view.dart';

class _HomeViewWidget extends StatelessWidget {
  const _HomeViewWidget();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        return Form(
          key: cubit.formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: AppPadding.allpadding,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  DropdownMenu<String>(
                    width: 350,
                    onSelected: (value) {
                      cubit.categoryIDControler.text = value ?? '';
                      log('selected $value');
                    },
                    label: const Text('Select Category '),
                    dropdownMenuEntries: List.generate(
                      cubit.categoryModel.length,
                      (index) {
                        return DropdownMenuEntry(
                            value: cubit.categoryModel[index].id.toString(),
                            label: cubit.categoryModel[index].name.toString());
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Material(
                    elevation: 5,
                    child: Container(
                      width: 150,
                      height: 150,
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
                                      width: 85,
                                      File(cubit.image!.path),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: cubit.nameControler,
                    label: 'Name',
                    keyboardType: TextInputType.name,
                    validator: (username) {
                      if (username?.isEmpty ?? true) {
                        return "Please enter a name";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: cubit.descriptionControler,
                    label: 'Description',
                    keyboardType: TextInputType.name,
                    validator: (description) {
                      if (description?.isEmpty ?? true) {
                        return "Please enter a category description";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: cubit.priceControler,
                    label: 'Price',
                    keyboardType: TextInputType.name,
                    validator: (price) {
                      if (price?.isEmpty ?? true) {
                        return "Please enter a price";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  CustomButtons(
                    text: 'Set Data',
                    onTap: () {
                      cubit.addProduct(context);
                    },
                  ),
                  const SizedBox(height: 20),
                  Builder(builder: (newContext) {
                    return CustomButtons(
                      color: Colors.black,
                      text: 'Add OR Edit Category',
                      onTap: () {
                        Navigator.push(
                          newContext,
                          MaterialPageRoute(
                            builder: (context) => BlocProvider.value(
                              value: newContext.read<HomeCubit>(),
                              child: const AddCategoryView(),
                            ),
                          ),
                        );
                      },
                    );
                  })
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
