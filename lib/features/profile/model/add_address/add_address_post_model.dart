import 'package:equatable/equatable.dart';

class AddressCreateRequest extends Equatable {
  final String city;
  final String region;
  final String lat;
  final String lang;
  final String type;

  const AddressCreateRequest({
    required this.city,
    required this.region,
    required this.lat,
    required this.lang,
    required this.type,
  });

  Map<String, dynamic> toJson() => {
    'city': city,
    'region': region,
    'lat': lat,
    'lang': lang,
    'type': type,
  };

  @override
  List<Object> get props => [city, region, lat, lang, type];
}
