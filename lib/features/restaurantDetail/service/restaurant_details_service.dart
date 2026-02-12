import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/restaurantDetail/cubit/restaurant_details_cubit.dart';
import 'package:pn_fl_foody_user/global/dio/dio_client.dart';

import '../model/restaurant_details_model.dart';

part 'restaurant_details_service_imp.dart';

abstract class RestaurantDetailsService {
  Future<RestaurantDetailsModel> getRestaurantDetails(int restaurantId);
}
