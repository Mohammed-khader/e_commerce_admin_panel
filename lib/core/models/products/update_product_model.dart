class UpdateProductModel {
  final String name;
  String image;
  final String description;
  final double price;

  UpdateProductModel({
    required this.name,
    required this.image,
    required this.description,
    required this.price,
  });
  factory UpdateProductModel.fromJson(Map<String, dynamic> product) {
    return UpdateProductModel(
      name: product['name'],
      description: product['description'],
      image: product['image'],
      price: product['price'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'image': image,
      'price': price,
    };
  }
}
