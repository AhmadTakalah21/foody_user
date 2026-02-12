import 'package:injectable/injectable.dart';

import '../../../global/dio/dio_client.dart';
import '../model/cart_model.dart';

part 'cart_service_imp.dart';
abstract class CartService {
  Future<void> addToCart({
    required int productId,
    int? sizeId,
    required int quantity,
    List<int> optionIds,
  });

  Future<void> updateCartQuantity({
    required int cartItemId,
    required int quantity,
  });

  Future<void> deleteCartItem(int cartItemId);

  Future<List<CartItemModel>> fetchCartItems();
}

