import 'dart:convert';
import 'package:flutter/material.dart';

@immutable
class SignUpPostModel {
  const SignUpPostModel({
    String? name,
    String? password,
    String? phone,
    String? email,
    String? fcmToken,
  })  : _name = name,
        _password = password,
        _phone = phone,
        _email = email,
        _fcmToken = fcmToken;

  final String? _name;
  final String? _password;
  final String? _phone;
  final String? _email;
  final String? _fcmToken;

  SignUpPostModel copyWith({
    String? name,
    String? password,
    String? phone,
    String? email,
    String? fcmToken,
  }) {
    return SignUpPostModel(
      name: name ?? _name,
      password: password ?? _password,
      phone: phone ?? _phone,
      email: email ?? _email,
      fcmToken: fcmToken ?? _fcmToken,
    );
  }

  String get name {
    if (_name == null || _name.isEmpty) {
      throw "Name is required";
    }
    return _name;
  }

  String get password {
    if (_password == null || _password.isEmpty) {
      throw "Password is required";
    } else if (_password.length < 8) {
      throw "Password can't be less than 8 characters";
    }
    return _password;
  }

  String get phone {
    if (_phone == null || _phone.isEmpty) {
      throw "Phone number is required";
    }
    return _phone;
  }

  String get email {
    final emailRegex =
    RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (_email == null || _email.isEmpty) {
      throw "Email is required";
    } else if (!emailRegex.hasMatch(_email)) {
      throw "Invalid email";
    }
    return _email;
  }

  String? get fcmToken => _fcmToken;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'password': password,
      'email': email,
      'phone': phone,
      if (fcmToken != null) 'fcm_token': fcmToken,
    };
  }

  factory SignUpPostModel.fromJson(Map<String, dynamic> map) {
    return SignUpPostModel(
      name: map['name'] as String?,
      password: map['password'] as String?,
      email: map['email'] as String?,
      phone: map['phone'] as String?,
      fcmToken: map['fcm_token'] as String?,
    );
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }

  factory SignUpPostModel.fromString(String jsonString) {
    return SignUpPostModel.fromJson(json.decode(jsonString));
  }
}
