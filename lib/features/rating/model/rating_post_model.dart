import 'dart:convert';
import 'package:flutter/foundation.dart';

@immutable
class RatePostModel {
  const RatePostModel({
    required String rateableType,
    required int rateableId,
    required int rating,
    required String comment,
  })  : _rateableType = rateableType,
        _rateableId = rateableId,
        _rating = rating,
        _comment = comment;

  final String _rateableType;
  final int _rateableId;
  final int _rating;
  final String _comment;

  RatePostModel copyWith({
    String? rateableType,
    int? rateableId,
    int? rating,
    String? comment,
  }) {
    return RatePostModel(
      rateableType: rateableType ?? _rateableType,
      rateableId: rateableId ?? _rateableId,
      rating: rating ?? _rating,
      comment: comment ?? _comment,
    );
  }

  String get rateableType {
    if (_rateableType.isEmpty) throw "rateableType is required";
    return _rateableType;
  }

  int get rateableId {
    if (_rateableId <= 0) throw "rateableId is required and must be > 0";
    return _rateableId;
  }

  int get rating {
    if (_rating < 1 || _rating > 5) throw "rating must be between 1 and 5";
    return _rating;
  }

  String get comment {
    if (_comment.isEmpty) throw "comment is required";
    return _comment;
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'rateable_type': rateableType,
      'rateable_id': rateableId,
      'rating': rating,
      'comment': comment,
    };
  }

  factory RatePostModel.fromJson(Map<String, dynamic> map) {
    return RatePostModel(
      rateableType: map['rateable_type'] as String,
      rateableId: map['rateable_id'] as int,
      rating: map['rating'] as int,
      comment: map['comment'] as String,
    );
  }

  factory RatePostModel.fromString(String jsonStr) {
    return RatePostModel.fromJson(json.decode(jsonStr));
  }

  @override
  String toString() => jsonEncode(toJson());
}
