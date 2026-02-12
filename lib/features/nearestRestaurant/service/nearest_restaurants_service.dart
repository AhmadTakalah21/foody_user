import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/home/cubit/home_cubit.dart';
import 'package:pn_fl_foody_user/global/dio/dio_client.dart';

import '../model/restaurant_model.dart';

part 'nearest_restaurants_service_imp.dart';

abstract class NearestRestaurantsService {
  Future<RestaurantResponseModel> getNearestRestaurants({
    int page,
    String? name,
    String? address,
    int? adminId,
  });
}

