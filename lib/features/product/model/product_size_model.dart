class ProductSizeModel {
  final int id;
  final String size;
  final double price;
  final String? image;

  ProductSizeModel({
    required this.id,
    required this.size,
    required this.price,
    this.image,
  });

  factory ProductSizeModel.fromJson(Map<String, dynamic> json) {
    return ProductSizeModel(
      id: json['id'] ?? 0,
      size: json['size'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'size': size,
    'price': price.toString(),
    'image': image,
  };
}
