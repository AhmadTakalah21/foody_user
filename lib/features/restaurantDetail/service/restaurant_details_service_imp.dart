part of 'restaurant_details_service.dart';

@Injectable(as: RestaurantDetailsService)
class RestaurantDetailsServiceImp implements RestaurantDetailsService {
  final DioClient dio;

  RestaurantDetailsServiceImp(this.dio);

  @override
  Future<RestaurantDetailsModel> getRestaurantDetails(int restaurantId) async {
    try {
      final response = await dio.get("/restaurants/show/$restaurantId");

      final data = response.data["data"];
      return RestaurantDetailsModel.fromJson(data);
    } catch (e) {
      // يمكنك تسجيل الخطأ هنا أو رميه مجددًا
      rethrow;
    }
  }
}
