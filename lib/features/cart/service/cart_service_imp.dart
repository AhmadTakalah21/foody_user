part of 'cart_service.dart';

@Injectable(as: CartService)
class CartServiceImp implements CartService {
  final dio = DioClient();

  @override
  Future<void> addToCart({
    required int productId,
    int? sizeId,
    required int quantity,
    List<int> optionIds = const [],
  }) async {
    final data = {
      'product_id': productId,
      'product_size_id': sizeId,
      'quantity': quantity,
      'options': optionIds,
    };

    try {
      await dio.post('/cart/store', data: data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateCartQuantity({
    required int cartItemId,
    required int quantity,
  }) async {
    final data = {
      'quantity': quantity,
    };

    try {
      await dio.post('/cart/update/$cartItemId', data: data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteCartItem(int cartItemId) async {
    try {
      await dio.delete('/cart/delete/$cartItemId');
    } catch (e) {
      rethrow;
    }
  }

  // 4. عرض محتوى السلة
  @override
  Future<List<CartItemModel>> fetchCartItems() async {
    try {
      final response = await dio.get('/cart/index');
      final List<dynamic> items = response.data['data'] ?? [];
      return items.map((e) => CartItemModel.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
