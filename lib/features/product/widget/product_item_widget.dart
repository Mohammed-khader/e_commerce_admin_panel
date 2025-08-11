part of '../view/product_view.dart';

class _ProductItemWidget extends StatelessWidget {
  const _ProductItemWidget({required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ProductDetalisView(product: product)));
        },
        child: Card(
          elevation: 5,
          child: Container(
            height: 120,
            color: Colors.white,
            child: Row(
              children: [
                _getProductImage(),
                _getProductInfo(),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getProductImage() {
    return Image.network(width: 120, product.image);
  }

  Widget _getProductInfo() {
    return SizedBox(
      width: 130,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 10),
              Text(product.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold, fontSize: 10)),
              const Spacer(),
              Text(
                '${product.price} \$',
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
