part of 'home_service.dart';

@injectable
class HomeServiceImp implements HomeService {
  final dio = DioClient();

  @override
  Future<List<CategoryModel>> getCategories({int? restaurantId}) async {
    try {
      final Map<String, dynamic> queryParams = {};
      if (restaurantId != null) queryParams['restaurant'] = restaurantId;

      final response = await dio.get(
        "/categories/index",
        queries: queryParams,
      );

      final List data = response.data['data'];
      return data
          .map((json) => CategoryModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception("Failed to load categories: $e");
    }
  }

  @override
  Future<List<RestaurantModel>> getNearestRestaurants({
    String? search,
    int? page,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {};
      if (search != null && search.isNotEmpty) queryParams['search'] = search;
      if (page != null) queryParams['page'] = page;

      final response = await dio.get(
        "/nearest_restaurants",
        queries: queryParams,
      );

      final List data = response.data['data'];
      return data
          .map((json) => RestaurantModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception("Failed to load restaurants: $e");
    }
  }

  @override
  Future<List<RecommendedModel>> getRecommendedProducts() async {
    try {
      final response = await dio.get("/products/recommended");

      final List data = response.data['data'];
      return data
          .map((json) => RecommendedModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception("Failed to load recommended products: $e");
    }
  }

  @override
  Future<List<OrderedProductModel>> getOrderedProducts() async {
    try {
      final response = await dio.get("/products/ordered");

      final List data = response.data['data'];
      return data
          .map((json) => OrderedProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception("Failed to load ordered products: $e");
    }
  }

}
