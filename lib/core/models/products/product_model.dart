class ProductModel {
  String? id;
  final String name;
  String? image;
  final String description;
  final double price;

  ProductModel({
    this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
  });
  factory ProductModel.fromJson(Map<String, dynamic> product) {
    return ProductModel(
      id: product['id'],
      name: product['name'],
      description: product['description'],
      image: product['image'],
      price: product['price'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'price': price,
    };
  }
}
