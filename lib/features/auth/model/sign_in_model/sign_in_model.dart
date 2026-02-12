import 'dart:convert';

import 'package:flutter/foundation.dart';

@immutable
class SignInModel {
  const SignInModel({
    required this.token,
  });
  final String token;

  @override
  String toString() {
    return jsonEncode(toJson());
  }

  factory SignInModel.fromString(String jsonString) {
    return SignInModel.fromJson(json.decode(jsonString));
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'token': token,
    };
  }

  factory SignInModel.fromJson(Map<String, dynamic> map) {
    return SignInModel(
      token: map['token'] as String,
    );
  }
}
