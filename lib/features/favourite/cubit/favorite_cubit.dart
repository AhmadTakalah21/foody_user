import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/cart/cubit/cart_cubit.dart';
import 'package:pn_fl_foody_user/features/home/cubit/home_cubit.dart';

import '../../nearestRestaurant/model/restaurant_model.dart';

part 'favorite_state.dart';

@injectable
class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  // final List<ItemModel> favouriteFoods = [
  //   ItemModel(
  //     id: 1,
  //     price: 10.00,
  //     image: "assets/food/food19.png",
  //     name: "Classic Cheese Burger",
  //     restaurant: "Bar61 Restaurant",
  //     rate: 5.0,
  //     review: 200,
  //     isFavorite: false
  //   ),
  //   ItemModel(
  //     id: 2,
  //     price: 12.00,
  //     image: "assets/foodDetail/food-image.png",
  //     name: "Margherita Pizza",
  //     restaurant: "Food Hunger",
  //     rate: 4.0,
  //     review: 200,
  //     isFavorite: false
  //   ),
  //   ItemModel(
  //     id: 3,
  //     price: 8.00,
  //     image: "assets/food/food20.png",
  //     name: "Chutney Sandwich",
  //     restaurant: "Food Hunger",
  //     rate: 5.0,
  //     review: 200,
  //     isFavorite: false
  //   ),
  // ];


  // Future<void> getFavoriteFoods() async {
  //   emit(FavoriteFoodLoading());
  //   try {
  //     // TODO  remove duration and implement comment
  //     await Future.delayed(const Duration(seconds: 2));
  //
  //     if (isClosed) return;
  //
  //     if (favouriteFoods.isEmpty) {
  //       emit(FavoriteFoodEmpty("no_foods".tr()));
  //     } else {
  //       emit(FavoriteFoodSuccess(favouriteFoods));
  //     }
  //   } catch (e) {
  //     emit(FavoriteFoodFail(e.toString()));
  //   }
  // }

  // Future<void> getFavoriteRestaurants() async {
  //   emit(FavoriteRestaurantsLoading());
  //   try {
  //     // TODO  remove duration and implement comment
  //     await Future.delayed(const Duration(seconds: 2));
  //
  //     if (isClosed) return;
  //
  //     if (favouriteRestaurants.isEmpty) {
  //       emit(FavoriteRestaurantsEmpty("no_restaurants".tr()));
  //     } else {
  //       emit(FavoriteRestaurantsSuccess(favouriteRestaurants));
  //     }
  //   } catch (e) {
  //     emit(FavoriteRestaurantsFail(e.toString()));
  //   }
  // }

  void getItems(String type) {
    if (type == "foods") {
      // getFavoriteFoods();
    } else {
      // getFavoriteRestaurants();
    }
  }

  // void removeRestaurant(int id) {
  //   favouriteRestaurants.removeWhere((restuarant) => restuarant.id == id);
  //   if (favouriteRestaurants.isEmpty) {
  //     emit(FavoriteRestaurantsEmpty("no_restaurants".tr()));
  //   } else {
  //     emit(FavoriteRestaurantsSuccess(favouriteRestaurants));
  //   }
  // }

  // void removeFood(int id) {
  //   favouriteFoods.removeWhere((food) => food.id == id);
  //   if (favouriteFoods.isEmpty) {
  //     emit(FavoriteFoodEmpty("no_foods".tr()));
  //   } else {
  //     emit(FavoriteFoodSuccess(favouriteFoods));
  //   }
  // }
}
