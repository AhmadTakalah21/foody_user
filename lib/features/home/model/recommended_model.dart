class RecommendedModel {
  final int id;
  final String name;
  final String recipe;
  final String description;
  final String path;
  final double defaultPrice;
  final int stars;

  RecommendedModel({
    required this.id,
    required this.name,
    required this.recipe,
    required this.description,
    required this.path,
    required this.defaultPrice,
    required this.stars,
  });

  factory RecommendedModel.fromJson(Map<String, dynamic> json) {
    return RecommendedModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      recipe: json['recipe'] ?? '',
      description: json['description'] ?? '',
      path: json['path'] ?? '',
      defaultPrice: (json['default_price'] as num?)?.toDouble() ?? 0.0,
      stars: json['stars'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'recipe': recipe,
      'description': description,
      'path': path,
      'default_price': defaultPrice,
      'stars': stars,
    };
  }
}
