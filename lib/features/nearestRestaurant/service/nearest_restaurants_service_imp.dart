part of 'nearest_restaurants_service.dart';

@Injectable(as: NearestRestaurantsService)
class NearestRestaurantsServiceImp implements NearestRestaurantsService {
  final dio = DioClient();

  @override
  Future<RestaurantResponseModel> getNearestRestaurants({
    int page = 1,
    String? name,
    String? address,
    int? adminId,
  }) async {
    try {
      final queryParams = {
        'page': page,
        if (name != null && name.isNotEmpty) 'name': name,
        if (address != null && address.isNotEmpty) 'address': address,
        if (adminId != null) 'admin_id': adminId.toString(),
      };

      final response = await dio.get(
        "/restaurants/index",
        queries: queryParams,
      );

      final responseModel = RestaurantResponseModel.fromJson(response.data);

      if (responseModel.success) {
        return responseModel;
      } else {
        throw Exception(
          responseModel.message.isNotEmpty
              ? responseModel.message
              : 'فشل في تحميل المطاعم القريبة',
        );
      }
    } catch (e, stackTrace) {
      print('خطأ في getNearestRestaurants: $e');
      print(stackTrace);
      rethrow;
    }
  }
}
