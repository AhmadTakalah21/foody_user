import 'dart:convert';
import 'package:flutter/foundation.dart';

@immutable
class SignInPostModel {
  const SignInPostModel({
    String? identifier,
    String? password,
    this.fcmToken,
  })  : _identifier = identifier,
        _password = password;

  final String? _identifier;
  final String? _password;
  final String? fcmToken;

  String get username {
    if (_identifier == null || _identifier.isEmpty) {
      throw "username_empty";
    }
    return _identifier;
  }

  String get password {
    if (_password == null || _password.isEmpty) {
      throw "password_empty";
    } else if (_password.length < 8) {
      throw "Password can't be less than 8 characters";
    }
    return _password;
  }

  SignInPostModel copyWith({
    String? identifier,
    String? password,
    String? fcmToken,
  }) {
    return SignInPostModel(
      identifier: identifier ?? _identifier,
      password: password ?? _password,
      fcmToken: fcmToken ?? this.fcmToken,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'email_or_username': username,
      'password': password,
      if (fcmToken != null) 'fcm_token': fcmToken,
    };
  }

  factory SignInPostModel.fromJson(Map<String, dynamic> map) {
    return SignInPostModel(
      identifier: map['email_or_username'] as String?,
      password: map['password'] as String?,
      fcmToken: map['fcm_token'] as String?,
    );
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }

  factory SignInPostModel.fromString(String jsonString) {
    return SignInPostModel.fromJson(json.decode(jsonString));
  }
}
