part of '../view/product_detalis_view.dart';

class _ProductInfoWidget extends StatelessWidget {
  const _ProductInfoWidget({required this.productDetails});
  final ProductModel productDetails;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.allpadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Card(child: Image.network(productDetails.image, width: 250)),
          ),
          const SizedBox(height: 10),
          const CustomTextField(label: 'Name'),
          const SizedBox(height: 10),
          const CustomTextField(label: 'Description'),
          const SizedBox(height: 10),
          const CustomTextField(label: 'Price'),
          const SizedBox(height: 25),
          CustomButtons(
            text: 'Update Product',
            onTap: () {},
          ),
          const SizedBox(height: 15),
          CustomButtons(
            color: Colors.red,
            text: 'Delete Product',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
