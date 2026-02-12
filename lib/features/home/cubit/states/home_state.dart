part of '../home_cubit.dart';

@immutable
abstract class HomeState {}

final class HomeInitial extends HomeState {}

abstract class CategoriesState extends HomeState {}

class CategoriesInitial extends CategoriesState {}

class CategoriesLoading extends CategoriesState {}

class CategoriesSuccess extends CategoriesState {
  final List<CategoryModel> categories;

  CategoriesSuccess(this.categories);
}

class CategoriesEmpty extends CategoriesState {
  final String message;

  CategoriesEmpty(this.message);
}

class CategoriesFail extends CategoriesState {
  final String error;

  CategoriesFail(this.error);
}

abstract class RecommendedState extends HomeState {}

class RecommendedInitial extends RecommendedState {}

class RecommendedLoading extends RecommendedState {}

class RecommendedSuccess extends RecommendedState {
  final List<RecommendedModel> recommended;

  RecommendedSuccess(this.recommended);
}

class RecommendedEmpty extends RecommendedState {
  final String message;

  RecommendedEmpty(this.message);
}

class RecommendedFail extends RecommendedState {
  final String error;

  RecommendedFail(this.error);
}

abstract class RestaurantsState extends HomeState {}

class RestaurantsInitial extends RestaurantsState {}

class RestaurantsLoading extends RestaurantsState {}

class RestaurantsSuccess extends RestaurantsState {
  final List<RestaurantModel> restaurants;

  RestaurantsSuccess(this.restaurants);
}

class RestaurantsEmpty extends RestaurantsState {
  final String message;

  RestaurantsEmpty(this.message);
}

class RestaurantsFail extends RestaurantsState {
  final String error;

  RestaurantsFail(this.error);
}

abstract class ProductsState extends HomeState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<OrderedProductModel> products;

  ProductsSuccess(this.products);
}

class ProductsEmpty extends ProductsState {
  final String message;

  ProductsEmpty(this.message);
}

class ProductsFail extends ProductsState {
  final String error;

  ProductsFail(this.error);
}
