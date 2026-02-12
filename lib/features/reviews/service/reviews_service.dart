import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/foodDetail/cubit/food_detail_cubit.dart';
import 'package:pn_fl_foody_user/global/dio/dio_client.dart';

import '../../restaurantDetail/model/restaurant_details_model.dart';

part 'reviews_service_imp.dart';

abstract class ReviewsService {
  Future<List<ReviewModel>> getReviews(String type, int id);
}
