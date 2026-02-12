class ProductOptionModel {
  final int id;
  final String option;
  final double price;
  final bool isActive;
  bool isSelected;

  ProductOptionModel({
    required this.id,
    required this.option,
    required this.price,
    required this.isActive,
    this.isSelected = false,
  });

  factory ProductOptionModel.fromJson(Map<String, dynamic> json) {
    return ProductOptionModel(
      id: json['id'] ?? 0,
      option: json['option'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      isActive: json['isActive'] == 1 || json['isActive'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'option': option,
    'price': price.toString(),
    'isActive': isActive ? 1 : 0,
    'isSelected': isSelected,
  };
}
