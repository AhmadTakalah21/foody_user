part of '../profile_cubit.dart';

class AskForHelpState extends ProfileState {}

class AskForHelpInitial extends AskForHelpState {}

class AskForHelpLoading extends AskForHelpState {}

class AskForHelpSuccess extends AskForHelpState {
  final String message;

  AskForHelpSuccess(this.message);
}

class AskForHelpFail extends AskForHelpState {
  final String error;

  AskForHelpFail(this.error);
}
