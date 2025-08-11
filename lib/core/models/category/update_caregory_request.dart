class UpdateCaregoryRequest {
  final String? name;
  String? image;

  UpdateCaregoryRequest({
    required this.name,
    this.image,
  });

  Map<String, dynamic> toJson() {
    return {'name': name, 'image': image};
  }
}
