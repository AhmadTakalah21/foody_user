import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/global/dio/dio_client.dart';
import '../../nearestRestaurant/model/restaurant_model.dart';
import '../model/category_model.dart';
import '../model/product_ordered_model.dart';
import '../model/recommended_model.dart';

part 'home_service_imp.dart';

abstract class HomeService {
  Future<List<CategoryModel>> getCategories({
    int? restaurantId,
  });

  Future<List<RestaurantModel>> getNearestRestaurants({
    String? search,
    int? page,
  });
  Future<List<RecommendedModel>> getRecommendedProducts();

  Future<List<OrderedProductModel>> getOrderedProducts();

}
