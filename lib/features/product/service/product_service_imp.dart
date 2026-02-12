part of 'product_service.dart';

@Injectable(as: ProductService)
class ProductServiceImp implements ProductService {
  final dio = DioClient();

  @override
  @override
  Future<List<ProductModel>> getProducts({
    int? restaurantId,
    int? categoryId,
    int? supCategoryId,
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {
        'page': page,
        'per_page': perPage,
      };

      if (restaurantId != null) queryParams['restaurant'] = restaurantId;
      if (categoryId != null) queryParams['category'] = categoryId;
      if (supCategoryId != null) queryParams['sup_category'] = supCategoryId;

      final response = await dio.get(
        '/products/index',
        queries: queryParams,
      );

      final data = response.data['data'] as List;

      return data
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }


}