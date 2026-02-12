class CategoryModel {
  CategoryModel({
    required this.id,
    required this.name,
    this.image,
    this.isSup,
    this.supCategory,
  });

  final int id;
  final String? image;
  final String name;
  final bool? isSup;
  final String? supCategory;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'image': image,
      'name': name,
      'is_sup': isSup == true ? 1 : 0,
      'sup_category': supCategory,
    };
  }

  factory CategoryModel.fromJson(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as int,
      image: map['image'] as String?,
      name: map['name'] as String,
      isSup: map['is_sup'] == null ? null : map['is_sup'] == true || map['is_sup'] == 1,
      supCategory: map['sup_category'] as String?,
    );
  }
}
