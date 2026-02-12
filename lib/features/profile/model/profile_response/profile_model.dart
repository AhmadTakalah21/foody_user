import '../../../restaurantDetail/model/restaurant_details_model.dart';

class ProfileResponse {
  final bool success;
  final String message;
  final ProfileData data;
  final int code;
  final List<dynamic> pagination;

  ProfileResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.code,
    required this.pagination,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: ProfileData.fromJson(json['data'] ?? {}),
      code: json['code'] ?? 0,
      pagination: List<dynamic>.from(json['pagination'] ?? []),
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

class ProfileData {
  final int id;
  final String name;
  final String email;
  final dynamic emailVerifiedAt;
  final dynamic phone;
  final int isActive;
  final String roles;
  final List<AddressModel> address;

  ProfileData({
    required this.id,
    required this.name,
    required this.email,
    this.emailVerifiedAt,
    this.phone,
    required this.isActive,
    required this.roles,
    required this.address,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      emailVerifiedAt: json['email_verified_at'],
      phone: json['phone'],
      isActive: json['isActive'] ?? 0,
      roles: json['roles'] ?? '',
      address: List<AddressModel>.from(
          (json['address'] ?? []).map((x) => AddressModel.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'email_verified_at': emailVerifiedAt,
      'phone': phone,
      'isActive': isActive,
      'roles': roles,
      'address': List<dynamic>.from(address.map((x) => x.toJson())),
    };
  }
}
