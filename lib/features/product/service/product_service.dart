import 'package:injectable/injectable.dart';
import '../../../global/dio/dio_client.dart';
import '../model/product_model.dart';
part 'product_service_imp.dart';

abstract class ProductService {
  Future<List<ProductModel>> getProducts({
    int? categoryId,
    int? restaurantId,
    int? supCategoryId,
    int page = 1,
    int perPage = 10,
  });
}

