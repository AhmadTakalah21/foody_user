part of '../profile_cubit.dart';

sealed class ProfileState{}

final class ProfileInitial extends ProfileState {}

final class AddressesState extends ProfileState {}

final class AddressesInitial extends AddressesState {}

final class AddressesLoading extends AddressesState {}

final class AddressesSuccess extends AddressesState {
  final List<AddressModel> addresses;

  AddressesSuccess(this.addresses);
}

final class AddressesEmpty extends AddressesState {
  final String message;

  AddressesEmpty(this.message);
}

final class AddressesFail extends AddressesState {
  final String error;

  AddressesFail(this.error);
}
final class OrderPlacing extends ProfileState {}

final class OrderSuccess extends ProfileState {}

final class OrderFailed extends ProfileState {
  final String error;

  OrderFailed(this.error);
}
