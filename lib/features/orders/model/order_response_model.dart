
class OrdersResponseModel {
  final bool status;
  final List<OrderModel> data;
  final MetaModel meta;
  final String message;

  OrdersResponseModel({
    required this.status,
    required this.data,
    required this.meta,
    required this.message,
  });

  factory OrdersResponseModel.fromJson(Map<String, dynamic> json) {
    return OrdersResponseModel(
      status: json['status'] ?? false,
      data: (json['data'] as List<dynamic>)
          .map((e) => OrderModel.fromJson(e))
          .toList(),
      meta: MetaModel.fromJson(json['meta']),
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data.map((e) => e.toJson()).toList(),
      'meta': meta.toJson(),
      'message': message,
    };
  }
}

class OrderModel {
  final int id;
  final String totalPrice;
  final String status;
  final String paymentStatus;
  final UserModel user;
  final List<OrderItemModel> items;
  final RestaurantModel restaurant;
  final String createdAt;

  OrderModel({
    required this.id,
    required this.totalPrice,
    required this.status,
    required this.paymentStatus,
    required this.user,
    required this.items,
    required this.restaurant,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      totalPrice: json['total_price'] ?? '0.0',
      status: json['status'] ?? '',
      paymentStatus: json['payment_status'] ?? '',
      user: UserModel.fromJson(json['user']),
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderItemModel.fromJson(e))
          .toList(),
      restaurant: RestaurantModel.fromJson(json['restaurant']),
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'total_price': totalPrice,
      'status': status,
      'payment_status': paymentStatus,
      'user': user.toJson(),
      'items': items.map((e) => e.toJson()).toList(),
      'restaurant': restaurant.toJson(),
      'created_at': createdAt,
    };
  }
}

class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
    };
  }
}

class OrderItemModel {
  final int id;
  final String name;
  final String recipe;
  final String description;
  final String? image;
  final double defaultPrice;
  final double rate;

  OrderItemModel({
    required this.id,
    required this.name,
    required this.recipe,
    required this.description,
    required this.image,
    required this.defaultPrice,
    required this.rate,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'],
      name: json['name'] ?? '',
      recipe: json['recipe'] ?? '',
      description: json['description'] ?? '',
      image: json['image'],
      defaultPrice: (json['default_price'] as num?)?.toDouble() ?? 0.0,
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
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
    };
  }
}

class RestaurantModel {
  final int id;
  final String name;
  final String coverImage;

  RestaurantModel({
    required this.id,
    required this.name,
    required this.coverImage,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['id'],
      name: json['name'] ?? '',
      coverImage: json['cover_image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'cover_image': coverImage,
    };
  }
}

class MetaModel {
  final int total;
  final int count;
  final int perPage;
  final int currentPage;
  final int totalPages;

  MetaModel({
    required this.total,
    required this.count,
    required this.perPage,
    required this.currentPage,
    required this.totalPages,
  });

  factory MetaModel.fromJson(Map<String, dynamic> json) {
    return MetaModel(
      total: json['total'] ?? 0,
      count: json['count'] ?? 0,
      perPage: json['per_page'] ?? 10,
      currentPage: json['current_page'] ?? 1,
      totalPages: json['total_pages'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'count': count,
      'per_page': perPage,
      'current_page': currentPage,
      'total_pages': totalPages,
    };
  }
}
