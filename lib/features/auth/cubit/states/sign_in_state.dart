part of '../auth_cubit.dart';

@immutable
class SignInState extends AuthState {}

final class SignInInitial extends SignInState {}

final class SignInLoading extends SignInState {}

final class SignInSuccess extends SignInState {
  final SignInModel signInModel;

  SignInSuccess(this.signInModel);
}

final class SignUpSuccess extends SignInState {
  final SignInModel signInModel;

  SignUpSuccess(this.signInModel);
}

final class SignInFail extends SignInState {
  final String error;

  SignInFail(this.error);
}

final class SignOutSuccess extends SignInState {
  final String message;

  SignOutSuccess(this.message);
}

final class VerifyEmailSuccess extends SignInState {
  final String message;

  VerifyEmailSuccess(this.message);
}
