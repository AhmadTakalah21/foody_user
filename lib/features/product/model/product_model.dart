
import 'package:pn_fl_foody_user/features/product/model/product_option_model.dart';
import 'package:pn_fl_foody_user/features/product/model/product_size_model.dart';

import '../../home/model/category_model.dart';
import '../../restaurantDetail/model/restaurant_details_model.dart';

class ProductModel {
  final int id;
  final String name;
  final double? price;
  final double? rate;
  final String? image;
  final String? recipe;
  final String? description;
  final CategoryModel? category;
  final bool? isSup;
  final String? supCategory;
  final List<ReviewModel> review;
  final List<ProductSizeModel> productSizes;
  final List<ProductOptionModel> productOptions;

  ProductModel({
    required this.id,
    required this.name,
    this.price,
    this.rate,
    this.image,
    this.recipe,
    this.description,
    this.category,
    this.isSup,
    this.supCategory,
    this.review = const [],
  this.productSizes = const [],
    this.productOptions = const [],
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: (json['default_price'] is int) ? (json['default_price'] as int).toDouble() : json['default_price']?.toDouble(),
      rate: (json['rate'] is int) ? (json['rate'] as int).toDouble() : json['rate']?.toDouble(),
      image: json['image'],
      recipe: json['recipe'],
      description: json['description'],
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'])
          : null,
      isSup: json['is_sup'] == null ? null : json['is_sup'] == true || json['is_sup'] == 1,
      supCategory: json['sup_category'],
      review: (json['review'] as List<dynamic>?)
          ?.map((e) => ReviewModel.fromJson(e))
          .toList() ?? [],
      productSizes: (json['product_size'] as List<dynamic>?)
          ?.map((e) => ProductSizeModel.fromJson(e))
          .toList() ?? [],
      productOptions: (json['product_options'] as List<dynamic>?)
          ?.map((e) => ProductOptionModel.fromJson(e))
          .toList() ?? [],
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'default_price': price,
      'rate': rate,
      'recipe': recipe,
      'description': description,
      'category': category?.toJson(),
      'is_sup': isSup,
      'sup_category': supCategory,
      'review': review,
      'product_size': productSizes.map((e) => e.toJson()).toList(),
      'product_options': productOptions.map((e) => e.toJson()).toList(),
    };
  }
}
