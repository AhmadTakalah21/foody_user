part of 'nearest_restaurants_cubit.dart';

sealed class NearestRestaurantsState {}

final class NearestRestaurantsInitial extends NearestRestaurantsState {}

final class NearestRestaurantsLoading extends NearestRestaurantsState {}

final class NearestRestaurantsSuccess extends NearestRestaurantsState {
  final List<RestaurantModel> restaurants;
  final bool hasMore;
  final bool isLoadingMore;

  NearestRestaurantsSuccess({
    required this.restaurants,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  NearestRestaurantsSuccess copyWith({
    List<RestaurantModel>? restaurants,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return NearestRestaurantsSuccess(
      restaurants: restaurants ?? this.restaurants,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

final class NearestRestaurantsEmpty extends NearestRestaurantsState {
  final String message;

  NearestRestaurantsEmpty(this.message);
}

final class NearestRestaurantsFail extends NearestRestaurantsState {
  final String error;

  NearestRestaurantsFail(this.error);
}
