part of 'food_detail_cubit.dart';

abstract class FoodDetailState extends Equatable {
  const FoodDetailState();

  @override
  List<Object?> get props => [];
}

class FoodDetailInitial extends FoodDetailState {}

class ItemDetailsLoading extends FoodDetailState {}

class ItemDetailsSuccess extends FoodDetailState {
  final ProductModel product;

  const ItemDetailsSuccess(this.product);

  @override
  List<Object?> get props => [product];
}

class ItemDetailsFail extends FoodDetailState {
  final String error;

  const ItemDetailsFail(this.error);

  @override
  List<Object?> get props => [error];
}
