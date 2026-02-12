import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:meta/meta.dart';

@immutable
class AskHelpModel {
  const AskHelpModel({
    String? name,
    String? email,
    String? message,
  })  : _name = name,
        _email = email,
        _message = message;

  final String? _name;
  final String? _email;
  final String? _message;

  String get name {
    if (_name == null || _name.isEmpty) {
      throw "name_required".tr();
    }
    return _name;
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

  String get message {
    if (_message == null || _message.isEmpty) {
      throw "message_required".tr();
    }
    return _message;
  }

  AskHelpModel copyWith({
    String? name,
    String? email,
    String? message,
  }) {
    return AskHelpModel(
      name: name ?? _name,
      email: email ?? _email,
      message: message ?? _message,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'message': message,
    };
  }

  factory AskHelpModel.fromJson(Map<String, dynamic> map) {
    return AskHelpModel(
      name: map['name'] != null ? map['name'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      message: map['message'] != null ? map['message'] as String : null,
    );
  }

  @override
  String toString() => json.encode(toJson());

  factory AskHelpModel.fromString(String source) =>
      AskHelpModel.fromJson(json.decode(source));
}
