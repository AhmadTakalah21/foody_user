class ReviewModel {
  final String? name;
  final String? image;
  final double rate;
  final String? comment;
  final String? createdAt;

  ReviewModel({
    this.name,
    this.image,
    required this.rate,
    this.comment,
    this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      name: json['name'] ?? '',
      image: json['image'],
      rate: double.tryParse(json['rate'].toString()) ?? 0.0,
      comment: json['comment'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'rate': rate.toStringAsFixed(1),
      'comment': comment,
      'created_at': createdAt,
    };
  }
}
