class CategoryResponseModel {
  String? id;
  final String? name;
  String? image;

  CategoryResponseModel({
    this.id,
    required this.name,
    this.image,
  });
  factory CategoryResponseModel.fromJson(Map<String, dynamic> data) {
    return CategoryResponseModel(
      id: data['id'],
      name: data['name'],
      image: data['image'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
    };
  }
}
