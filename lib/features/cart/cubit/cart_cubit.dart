import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../product/model/product_model.dart';
import '../../product/model/product_option_model.dart';
import '../../product/model/product_size_model.dart';
import '../model/cart_model.dart';
import '../service/cart_service.dart';

part 'cart_state.dart';

@injectable
class CartCubit extends Cubit<CartState> {
  CartCubit(this.cartService) : super(CartInitial());

  final CartService cartService;

  List<CartItemModel> cartItems = [];
  double total = 0;
  double serviceText = 2.50;
  double deliveryCharge = 1.50;
  double totalPrice = 0;

  void resetParams() {
    cartItems.clear();
    total = 0;
    totalPrice = serviceText + deliveryCharge;
  }

  Future<void> addToCart({
    required ProductModel product,
    ProductSizeModel? selectedSize,
    required int count,
    List<ProductOptionModel> selectedOptions = const [],
  }) async {
    emit(CartLoading());
    try {
      await cartService.addToCart(
        productId: product.id,
        sizeId: selectedSize?.id,
        quantity: count,
        optionIds: selectedOptions.map((e) => e.id).toList(),
      );

      final cartItem = CartItemModel(
        item: product,
        count: count,
        selectedSize: selectedSize,
        selectedOptions: selectedOptions,
      );

      cartItems.add(cartItem);
      _recalculateTotal();
      emit(CartSuccess(cartItems, total));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> fetchCart() async {
    emit(CartLoading());
    try {
      cartItems = await cartService.fetchCartItems();
      _recalculateTotal();
      if (cartItems.isEmpty) {
        emit(const CartEmpty("no_items"));
      } else {
        emit(CartSuccess(cartItems, total));
      }
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> removeItem(int cartItemId) async {
    try {
      await cartService.deleteCartItem(cartItemId);
      cartItems.removeWhere((item) => item.id == cartItemId);
      _recalculateTotal();
      getCartItems();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> updateQuantity(int cartItemId, int newCount) async {
    try {
      await cartService.updateCartQuantity(
        cartItemId: cartItemId,
        quantity: newCount,
      );

      final index = cartItems.indexWhere((e) => e.id == cartItemId);
      if (index != -1) {
        cartItems[index] = cartItems[index].copyWith(count: newCount);
        _recalculateTotal();
        emit(CartSuccess(cartItems, total));
      }
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  void increaseItemCount(ProductModel product) {
    final index = cartItems.indexWhere((item) => item.item.id == product.id);
    if (index != -1) {
      final updated = cartItems[index].copyWith(
        count: cartItems[index].count + 1,
      );
      cartItems[index] = updated;
      _recalculateTotal();
      emit(CartSuccess(cartItems, total));
    }
  }

  void decreaseItemCount(ProductModel product) {
    final index = cartItems.indexWhere((item) => item.item.id == product.id);
    if (index != -1 && cartItems[index].count > 1) {
      final updated = cartItems[index].copyWith(
        count: cartItems[index].count - 1,
      );
      cartItems[index] = updated;
      _recalculateTotal();
      emit(CartSuccess(cartItems, total));
    }
  }

  void getCartItems() {
    if (cartItems.isEmpty) {
      emit(const CartEmpty("no_items"));
    } else {
      emit(CartSuccess(cartItems, total));
    }
  }

  void _recalculateTotal() {
    total = 0;

    for (final item in cartItems) {
      double itemPrice = item.item.price ?? 0.0;

      if (item.selectedSize != null && item.selectedSize!.price != null) {
        itemPrice = item.selectedSize!.price!;
      }

      final optionsPrice = item.selectedOptions.fold<double>(
        0,
            (sum, option) => sum + (option.price ?? 0.0),
      );

      total += (itemPrice + optionsPrice) * item.count;
    }

    totalPrice = total + serviceText + deliveryCharge;
  }

}

