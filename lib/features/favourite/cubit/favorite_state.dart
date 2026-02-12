part of 'favorite_cubit.dart';

sealed class FavoriteState {}

final class FavoriteInitial extends FavoriteState {}

class FavoriteFoodState extends FavoriteState {}

class FavoriteFoodInitial extends FavoriteFoodState {}

class FavoriteFoodLoading extends FavoriteFoodState {}

class FavoriteFoodSuccess extends FavoriteFoodState {
  // final List<ItemModel> foods;

  // FavoriteFoodSuccess(this.foods);
}

class FavoriteFoodEmpty extends FavoriteFoodState {
  final String message;

  FavoriteFoodEmpty(this.message);
}

class FavoriteFoodFail extends FavoriteFoodState {
  final String error;

  FavoriteFoodFail(this.error);
}

class FavoriteRestaurantsState extends FavoriteState {}

class FavoriteRestaurantsInitial extends FavoriteRestaurantsState {}

class FavoriteRestaurantsLoading extends FavoriteRestaurantsState {}

class FavoriteRestaurantsSuccess extends FavoriteRestaurantsState {
  final List<RestaurantModel> restaurants;

  FavoriteRestaurantsSuccess(this.restaurants);
}

class FavoriteRestaurantsEmpty extends FavoriteRestaurantsState {
  final String message;

  FavoriteRestaurantsEmpty(this.message);
}

class FavoriteRestaurantsFail extends FavoriteRestaurantsState {
  final String error;

  FavoriteRestaurantsFail(this.error);
}
