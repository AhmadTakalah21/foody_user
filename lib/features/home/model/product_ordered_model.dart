class OrderedProductModel {
  final int id;
  final String name;
  final String recipe;
  final String description;
  final String? image;
  final double defaultPrice;
  final double rate;
  final String restaurant;

  OrderedProductModel({
    required this.id,
    required this.name,
    required this.recipe,
    required this.description,
    required this.image,
    required this.defaultPrice,
    required this.rate,
    required this.restaurant,
  });

  factory OrderedProductModel.fromJson(Map<String, dynamic> json) {
    return OrderedProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      recipe: json['recipe'] ?? '',
      description: json['description'] ?? '',
      image: json['image'],
      defaultPrice: (json['default_price'] as num?)?.toDouble() ?? 0.0,
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      restaurant: json['restaurant'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'recipe': recipe,
      'description': description,
      'image': image,
      'default_price': defaultPrice,
      'rate': rate,
      'restaurant': restaurant,
    };
  }
}
