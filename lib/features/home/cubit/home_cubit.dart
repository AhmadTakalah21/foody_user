import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:pn_fl_foody_user/features/home/service/home_service.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import '../../nearestRestaurant/cubit/nearest_restaurants_cubit.dart';
import '../../nearestRestaurant/model/restaurant_model.dart';
import '../model/category_model.dart';
import '../model/product_ordered_model.dart';
import '../model/recommended_model.dart';

part 'states/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.homeService) : super(HomeInitial());

  final HomeService homeService;

  List<RecommendedModel> recommendedList = [];
  List<OrderedProductModel> productOrderedList = [];

  Future<void> getCategories() async {
    emit(CategoriesLoading());
    try {
      final categories = await homeService.getCategories();
      if (isClosed) return;
      if (categories.isEmpty) {
        emit(CategoriesEmpty("no_categories".tr()));
      } else {
        emit(CategoriesSuccess(categories));
      }
    } catch (e) {
      emit(CategoriesFail(e.toString()));
    }
  }

  Future<void> getRecommended() async {
    emit(RecommendedLoading());
    try {
      recommendedList = await homeService.getRecommendedProducts();
      if (isClosed) return;
      if (recommendedList.isEmpty) {
        emit(RecommendedEmpty("no_items".tr()));
      } else {
        emit(RecommendedSuccess(recommendedList));
      }
    } catch (e) {
      emit(RecommendedFail(e.toString()));
    }
  }

  Future<void> getRestaurants() async {
    emit(RestaurantsLoading());
    try {
      final nearestCubit = get<NearestRestaurantsCubit>();
      await nearestCubit.getNearestRestaurants();
      final restaurants = nearestCubit.responseModel?.data ?? [];
      if (isClosed) return;
      if (restaurants.isEmpty) {
        emit(RestaurantsEmpty("no_restaurants".tr()));
      } else {
        emit(RestaurantsSuccess(restaurants));
      }
    } catch (e) {
      emit(RestaurantsFail(e.toString()));
    }
  }

  Future<void> searchRestaurants(String search) async {
    emit(RestaurantsLoading());
    try {
      final restaurants = await homeService.getNearestRestaurants(search: search);
      if (isClosed) return;
      if (restaurants.isEmpty) {
        emit(RestaurantsEmpty("no_restaurants".tr()));
      } else {
        emit(RestaurantsSuccess(restaurants));
      }
    } catch (e) {
      emit(RestaurantsFail(e.toString()));
    }
  }

  Future<void> getProducts() async {
    emit(ProductsLoading());
    try {
      productOrderedList = await homeService.getOrderedProducts();
      if (isClosed) return;
      if (productOrderedList.isEmpty) {
        emit(ProductsEmpty("no_products".tr()));
      } else {
        emit(ProductsSuccess(productOrderedList));
      }
    } catch (e) {
      emit(ProductsFail(e.toString()));
    }
  }
}
