import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:pn_fl_foody_user/features/product/model/product_model.dart';

@immutable
class RestaurantDetailsResponse {
  final bool success;
  final String message;
  final RestaurantDetailsModel data;
  final int code;
  final List<dynamic> pagination;

  const RestaurantDetailsResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.code,
    required this.pagination,
  });

  factory RestaurantDetailsResponse.fromJson(Map<String, dynamic> json) {
    return RestaurantDetailsResponse(
      success: json['success'],
      message: json['message'],
      data: RestaurantDetailsModel.fromJson(json['data']),
      code: json['code'],
      pagination: json['pagination'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.toJson(),
      'code': code,
      'pagination': pagination,
    };
  }
}

@immutable
class RestaurantDetailsModel {
  final int id;
  final String? image;
  final String name;
  final double? rate;
  final AddressModel address;
  final String description;
  final List<ProductModel> mostPopular;
  final List<ReviewModel> reviews;
  final bool isFavorite;

  const RestaurantDetailsModel({
    required this.id,
    required this.image,
    required this.name,
    required this.rate,
    required this.address,
    required this.description,
    required this.mostPopular,
    required this.reviews,
    required this.isFavorite,
  });

  factory RestaurantDetailsModel.fromJson(Map<String, dynamic> json) {
    return RestaurantDetailsModel(
      id: json['id'],
      image: json['cover_image'] ?? json['image'],
      name: json['name'],
      rate: (json['rate'] != null) ? json['rate'].toDouble() : null,
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'])
          : const AddressModel(city: '', region: '', lat: '', lang: ''),
      description: json['description'] ?? '',
      mostPopular: (json['most_popular'] as List<dynamic>? ?? [])
          .map((e) => ProductModel.fromJson(e))
          .toList(),
      reviews: (json['reviews'] as List<dynamic>? ?? [])
          .map((e) => ReviewModel.fromJson(e))
          .toList(),
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'rate': rate,
      'address': address.toJson(),
      'description': description,
      'most_popular': mostPopular.map((e) => e.toJson()).toList(),
      'reviews': reviews.map((e) => e.toJson()).toList(),
      'isFavorite': isFavorite,
    };
  }
}

@immutable
class AddressModel {
  final String city;
  final String region;
  final String lat;
  final String lang;

  const AddressModel({
    required this.city,
    required this.region,
    required this.lat,
    required this.lang,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      city: json['city'],
      region: json['region'],
      lat: json['lat'],
      lang: json['lang'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'region': region,
      'lat': lat,
      'lang': lang,
    };
  }
}

@immutable
class ReviewModel {
  final int rating;
  final String comment;
  final UserModel user;
  final String createdAt;

  const ReviewModel({
    required this.rating,
    required this.comment,
    required this.user,
    required this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      rating: json['rating'],
      comment: json['comment'],
      user: UserModel.fromJson(json['user']),
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rating': rating,
      'comment': comment,
      'user': user.toJson(),
      'created_at': createdAt,
    };
  }
}

@immutable
class UserModel {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final String? image;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
    this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      role: json['role'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'image': image,
    };
  }
}
