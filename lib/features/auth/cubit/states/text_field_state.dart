part of '../auth_cubit.dart';

@immutable
class TextFieldState extends AuthState {
  const TextFieldState(this.type, {this.error});

  final TextFieldType type;
  final String? error;
}

enum TextFieldType {
  username,
  password,
  phoneNumber,
  email,
}
