import '../../product/model/product_model.dart';
import '../../product/model/product_option_model.dart';
import '../../product/model/product_size_model.dart';

class CartItemModel {
  final int? id;
  final ProductModel item;
  final int count;
  final ProductSizeModel? selectedSize;
  final List<ProductOptionModel> selectedOptions;

  CartItemModel({
    this.id,
    required this.item,
    required this.count,
    this.selectedSize,
    this.selectedOptions = const [],
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      item: ProductModel.fromJson(json['product']),
      count: json['quantity'] ?? 1,
      selectedSize: json['product_size'] != null
          ? ProductSizeModel.fromJson(json['product_size'])
          : null,
      selectedOptions: (json['product_options'] as List<dynamic>?)
          ?.map((e) => ProductOptionModel.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': item.id,
      'product_size_id': selectedSize?.id,
      'quantity': count,
      'options': selectedOptions.map((e) => e.id).toList(),
    };
  }

  CartItemModel copyWith({
    int? id,
    ProductModel? item,
    int? count,
    ProductSizeModel? selectedSize,
    List<ProductOptionModel>? selectedOptions,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      item: item ?? this.item,
      count: count ?? this.count,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedOptions: selectedOptions ?? this.selectedOptions,
    );
  }
}
