part of 'restaurant_food_cubit.dart';

abstract class RestaurantFoodState extends Equatable {
  const RestaurantFoodState();

  @override
  List<Object?> get props => [];
}

class RestaurantFoodInitial extends RestaurantFoodState {}

class RestaurantFoodLoading extends RestaurantFoodState {}

class RestaurantFoodSuccess extends RestaurantFoodState {
  final List<FoodCategoryModel> categories;

  const RestaurantFoodSuccess(this.categories);

  @override
  List<Object?> get props => [categories];
}

class RestaurantFoodFail extends RestaurantFoodState {
  final String message;

  const RestaurantFoodFail(this.message);

  @override
  List<Object?> get props => [message];
}
