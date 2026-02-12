class AddressModel {
  final int id;
  final String title;
  final String address;
  final String phoneNumber;
  final String city;
  final String region;
  final String lat;
  final String lang;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.title,
    required this.address,
    required this.phoneNumber,
    required this.city,
    required this.region,
    required this.lat,
    required this.lang,
    required this.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    final city = json['city']?.toString() ?? '';
    final region = json['region']?.toString() ?? '';
    return AddressModel(
      id: json['id'] ?? 0,
      title: json['type'] ?? '',
      phoneNumber: json['phone'] ?? '',
      address: '$city, $region',
      city: city,
      region: region,
      lat: json['lat']?.toString() ?? '',
      lang: json['lang']?.toString() ?? '',
      isDefault: (json['is_default'] ?? 0) == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': title,
      'phone': phoneNumber,
      'address': address,
      'city': city,
      'region': region,
      'lat': lat,
      'lang': lang,
      'is_default': isDefault ? 1 : 0,
    };
  }

  /// للطلب إلى API
  Map<String, dynamic> toApiJson() {
    return {
      'addressable_type': 'user',
      'city': city,
      'region': region,
      'lat': lat,
      'lang': lang,
      'type': title,
      'phone': phoneNumber,
      'is_default': isDefault ? 1 : 0,
    };
  }
}
