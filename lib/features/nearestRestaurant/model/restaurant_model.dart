import 'package:pn_fl_foody_user/features/profile/model/address_model/address_model.dart';

class RestaurantResponseModel {
  final bool success;
  final String message;
  final List<RestaurantModel> data;
  final int code;
  final PaginationWrapper pagination;

  RestaurantResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.code,
    required this.pagination,
  });

  factory RestaurantResponseModel.fromJson(Map<String, dynamic> json) {
    return RestaurantResponseModel(
      success: json['success'] ?? json['status'] ?? false,
      message: json['message'] ?? '',
      data: List<RestaurantModel>.from(
        (json['data'] ?? []).map((x) => RestaurantModel.fromJson(x)),
      ),
      code: json['code'] ?? 200,
      pagination: PaginationWrapper.fromJson(
        json['meta'] ?? {'pagination': {}},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.map((x) => x.toJson()).toList(),
      'code': code,
      'pagination': pagination.toJson(),
    };
  }
}

class RestaurantModel {
  final int id;
  final String name;
  final String? description;
  final String? coverImage;
  final String? logo;
  final AddressModel? address;
  final double? rate;
  late final bool isFavorite;
  final dynamic review;

  RestaurantModel({
    required this.id,
    required this.name,
    this.description,
    this.coverImage,
    this.logo,
    this.address,
    this.rate,
    required this.isFavorite,
    this.review,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      description: json['description'],
      coverImage: json['cover_image'],
      logo: json['logo'],
      address: json['address'] != null ? AddressModel.fromJson(json['address']) : null,
      rate: json['rate'] != null ? double.tryParse(json['rate'].toString()) : null,
      isFavorite: json['isFavorite'] ?? false,
      review: json['review'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'cover_image': coverImage,
      'logo': logo,
      'address': address?.toJson(),
      'rate': rate,
      'isFavorite': isFavorite,
      'review': review,
    };
  }
}


class PaginationWrapper {
  final Pagination pagination;

  PaginationWrapper({required this.pagination});

  factory PaginationWrapper.fromJson(Map<String, dynamic> json) {
    return PaginationWrapper(
      pagination: Pagination.fromJson(
        json['pagination'] ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pagination': pagination.toJson(),
    };
  }
}

class Pagination {
  final int? currentPage;
  final int? lastPage;
  final int? perPage;
  final int? total;
  final int? from;
  final int? to;
  final String? prevPageUrl;
  final String? nextPageUrl;
  final String? firstPageUrl;
  final String? lastPageUrl;

  Pagination({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
    this.from,
    this.to,
    this.prevPageUrl,
    this.nextPageUrl,
    this.firstPageUrl,
    this.lastPageUrl,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: json['current_page'],
      lastPage: json['total_pages'] ?? json['last_page'],
      perPage: json['per_page'],
      total: json['total'],
      from: json['from'],
      to: json['to'],
      prevPageUrl: json['prev_page_url'],
      nextPageUrl: json['next_page_url'],
      firstPageUrl: json['first_page_url'],
      lastPageUrl: json['last_page_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'last_page': lastPage,
      'per_page': perPage,
      'total': total,
      'from': from,
      'to': to,
      'prev_page_url': prevPageUrl,
      'next_page_url': nextPageUrl,
      'first_page_url': firstPageUrl,
      'last_page_url': lastPageUrl,
    };
  }
}
