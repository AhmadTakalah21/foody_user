part of 'orders_cubit.dart';

abstract class OrdersState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OrdersInitial extends OrdersState {}

class OrdersLoading extends OrdersState {}

class OrdersSuccess extends OrdersState {
  final List<OrderModel> orders;
  final bool hasMore;

  OrdersSuccess(this.orders, {this.hasMore = true});

  @override
  List<Object?> get props => [orders, hasMore];
}

class OrdersEmpty extends OrdersState {
  final String message;

  OrdersEmpty(this.message);

  @override
  List<Object?> get props => [message];
}

class OrdersFail extends OrdersState {
  final String error;

  OrdersFail(this.error);

  @override
  List<Object?> get props => [error];
}
