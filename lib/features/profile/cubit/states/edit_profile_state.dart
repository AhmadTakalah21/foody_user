part of '../profile_cubit.dart';

class EditProfileState extends ProfileState {}

class EditProfileInitial extends EditProfileState {}

class EditProfileLoading extends EditProfileState {}

class EditProfileSuccess extends EditProfileState {
  final String message;

  EditProfileSuccess(this.message);
}

class EditProfileFail extends EditProfileState {
  final String error;

  EditProfileFail(this.error);
}
