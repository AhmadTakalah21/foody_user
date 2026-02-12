part of 'restaurant_details_cubit.dart';

sealed class RestaurantDetailsState {}

final class RestaurantDetailsInitial extends RestaurantDetailsState {}

final class RestaurantDetailsLoading extends RestaurantDetailsState {}

final class RestaurantDetailsSuccess extends RestaurantDetailsState {
  final RestaurantDetailsModel restaurantDetails;

  RestaurantDetailsSuccess(this.restaurantDetails);
}

final class RestaurantDetailsFail extends RestaurantDetailsState {
  final String error;

  RestaurantDetailsFail(this.error);
}
