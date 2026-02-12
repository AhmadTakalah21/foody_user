import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// TODO : localize all texts

@immutable
class EditProfileModel {
  const EditProfileModel({
    String? name,
    String? phone,
    String? email,
  })  : _name = name,
        _phone = phone,
        _email = email;

  final String? _name;

  final String? _phone;

  final String? _email;

  EditProfileModel copyWith({
    String? name,
    String? phone,
    String? email,
  }) {
    return EditProfileModel(
      name: name ?? _name,
      phone: phone ?? _phone,
      email: email ?? _email,
    );
  }

  String get name {
    if (_name == null || _name.isEmpty) {
      throw "name_required".tr();
    }
    return _name;
  }

  String get phone {
    if (_phone == null || _phone.isEmpty) {
      throw "phone_required".tr();
    }
    return _phone;
  }

  String get email {
   final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

    if (_email == null || _email.isEmpty) {
      throw "email_required".tr();
    } else if (!emailRegex.hasMatch(_email)) {
      throw "invalid_email".tr();
    }
    return _email;
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'phone': phone,
    };
  }

  factory EditProfileModel.fromJson(Map<String, dynamic> map) {
    return EditProfileModel(
      name: map['name'] != null ? map['name'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      phone: map['phone'] != null ? map['phone'] as String : null,
    );
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }

  factory EditProfileModel.fromString(String jsonString) {
    return EditProfileModel.fromJson(json.decode(jsonString));
  }
}
