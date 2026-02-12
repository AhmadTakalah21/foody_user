import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../global/dio/dio_client.dart';
import '../model/rating_post_model.dart';

part 'rating_service_imp.dart';
abstract class RatingService {
  Future<void> storeRate(RatePostModel model);

}