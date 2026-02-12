// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

// TODO : localize all texts

@immutable
class VerifyModel {
  const VerifyModel({
    this.email,
    String? code,
  }) : _code = code;

  final String? email;
  final String? _code;

  String get code {
    if (_code == null || _code.isEmpty) {
      throw "code_empty";
    } else if (_code.length < 4) {
      throw "code_not_complet";
    }
    return _code;
  }

  VerifyModel copyWith({
    String? email,
    String? code,
  }) {
    return VerifyModel(
      email: email ?? this.email,
      code: code ?? _code,
    );
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }

  factory VerifyModel.fromString(String jsonString) {
    return VerifyModel.fromJson(json.decode(jsonString));
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'email': email,
      'code': code,
    };
  }

  factory VerifyModel.fromJson(Map<String, dynamic> map) {
    return VerifyModel(
      email: map['email'] != null ? map['email'] as String : null,
      code: map['code'] != null ? map['code'] as String : null,
    );
  }
}
