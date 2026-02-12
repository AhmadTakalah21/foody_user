part of  'cart_cubit.dart';

sealed class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

final class CartInitial extends CartState {}

final class CartLoading extends CartState {}

final class CartSuccess extends CartState {
  final List<CartItemModel> cartItems;
  final double price;

  const CartSuccess(this.cartItems, this.price);

  @override
  List<Object> get props => [cartItems, price];
}

final class CartEmpty extends CartState {
  final String message;

  const CartEmpty(this.message);

  @override
  List<Object> get props => [message];
}

final class CartError extends CartState {
  final String error;

  const CartError(this.error);

  @override
  List<Object> get props => [error];
}
