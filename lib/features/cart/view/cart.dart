import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/cart/cubit/cart_cubit.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/widget/column_builder.dart';

import '../../../global/dio/dio_client.dart';
import '../model/cart_model.dart';

abstract class CartViewCallBacks {
  void increaseItemCount(CartItemModel cartItem);

  void decreaseItemCount(CartItemModel cartItem);

  void onRemoveTap(CartItemModel cartItem);
}

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return const CartScreen();
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _Cartfeaturestate();
}

class _Cartfeaturestate extends State<CartScreen> implements CartViewCallBacks {
  late final CartCubit cartCubit = context.read();

  double serviceText = 2.50;
  double deliveryCharge = 1.50;

  @override
  void initState() {
    cartCubit.getCartItems();
    super.initState();
  }

  @override
  void increaseItemCount(CartItemModel cartItem) {
    setState(() {
      cartCubit.increaseItemCount(cartItem.item);
    });
  }

  @override
  void decreaseItemCount(CartItemModel cartItem) {
    if (cartItem.count > 1) {
      setState(() {
        cartCubit.decreaseItemCount(cartItem.item);
      });
    }
  }

  @override
  void onRemoveTap(CartItemModel cartItem) {
    if (cartItem.id != null) {
      cartCubit.removeItem(cartItem.id!);
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: whiteColor,
          centerTitle: false,
          titleSpacing: 20.0,
          title: const Text(
            "Cart",
            style: bold18Black,
          ),
        ),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartEmpty) {
              return emptyListContent();
            } else if (state is CartSuccess) {
              return ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  fixPadding * 2.0,
                  fixPadding / 2,
                  fixPadding * 2.0,
                  fixPadding * 4.0,
                ),
                children: [
                  cartItemListContent(state.cartItems),
                  totalPriceInfo(state.price),
                  heightSpace,
                  heightSpace,
                  proceedToCheckout()
                ],
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ));
  }

  Widget emptyListContent() {
    return Center(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding / 2,
            fixPadding * 2.0, fixPadding * 4.0),
        children: [
          Center(
            child: Image.asset(
              "assets/icons/empty-cart.png",
              height: 70.0,
              fit: BoxFit.cover,
            ),
          ),
          heightSpace,
          height5Space,
          const Text(
            "Your Cart Is Empty",
            style: bold18Grey,
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }

  Widget proceedToCheckout() {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/selectDeliveryAddress');
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: fixPadding * 2.0, vertical: fixPadding * 1.1),
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: const Text(
          "Proceed To Checkout",
          style: bold20White,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget totalPriceInfo(double subTotal) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        boxShadow: boxShadow,
        color: whiteColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(fixPadding),
            width: double.maxFinite,
            color: recColor,
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    "Sub Total",
                    style: semibold16Black,
                  ),
                ),
                widthSpace,
                Text(
                  //"\$${subTotal.toStringAsFixed(2)}",
                  "\$${cartCubit.total.toStringAsFixed(2)}",
                  style: semibold16Black,
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(fixPadding),
            child: Column(
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Service Tax",
                        style: medium16Black,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    widthSpace,
                    Text(
                      "\$${serviceText.toStringAsFixed(2)}",
                      style: medium16Black,
                    )
                  ],
                ),
                heightSpace,
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Delivery Charge",
                        style: medium16Black,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    widthSpace,
                    Text(
                      "\$${deliveryCharge.toStringAsFixed(2)}",
                      style: medium16Black,
                    )
                  ],
                ),
                heightSpace,
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Amount Payable",
                        style: bold16Primary,
                      ),
                    ),
                    widthSpace,
                    Text(
                      //"\$${(subTotal + serviceText + deliveryCharge).toStringAsFixed(2)}",
                      "\$${(cartCubit.totalPrice).toStringAsFixed(2)}",
                      style: bold16Primary,
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget cartItemListContent(List<CartItemModel> items) {
    return ColumnBuilder(
      itemBuilder: (context, index) {
        final cartItem = items[index];

        // احسب السعر الإجمالي لهذا العنصر
        final basePrice = cartItem.selectedSize?.price ?? cartItem.item.price ?? 0.0;
        final optionsPrice = cartItem.selectedOptions.fold<double>(
          0,
              (sum, e) => sum + (e.price ?? 0.0),
        );
        final totalItemPrice = (basePrice + optionsPrice) * cartItem.count;

        return Container(
          clipBehavior: Clip.hardEdge,
          margin: const EdgeInsets.only(bottom: fixPadding * 2.0),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: Column(
            children: [
              // صورة واسم وتقييم
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(fixPadding),
                      child: Row(
                        children: [
                          Container(
                            height: 65.0,
                            width: 65.0,
                            decoration: BoxDecoration(
                              color: whiteColor,
                              borderRadius: BorderRadius.circular(10.0),
                              image: DecorationImage(
                                image: NetworkImage('$storagePath${cartItem.item.image}'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          widthSpace,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cartItem.item.name,
                                  style: medium16Black,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                height5Space,
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: yellowColor, size: 17.0),
                                    width5Space,
                                    Expanded(
                                      child: Text(
                                        cartItem.item.rate?.toStringAsFixed(1) ?? '0.0',
                                        style: medium14Black,
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  removeIconButton(cartItem),
                ],
              ),

              // الحجم والإضافات والسعر
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: fixPadding, vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (cartItem.selectedSize != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          "Size: ${cartItem.selectedSize!.size}",
                          style: medium14Grey,
                        ),
                      ),
                    if (cartItem.selectedOptions.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          "Options: ${cartItem.selectedOptions.map((e) => e.option).join(', ')}",
                          style: medium14Grey,
                        ),
                      ),
                  ],
                ),
              ),

              // السعر والكمية
              Container(
                width: double.maxFinite,
                padding: const EdgeInsets.all(fixPadding),
                color: recColor,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "\$${totalItemPrice.toStringAsFixed(2)}",
                        style: semibold16Black,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    widthSpace,
                    addRemoveButton(Icons.remove, decreaseItemCount, cartItem),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: fixPadding),
                      child: Text(
                        cartItem.count.toString(),
                        style: semibold16Black,
                      ),
                    ),
                    addRemoveButton(Icons.add, increaseItemCount, cartItem),
                  ],
                ),
              )
            ],
          ),
        );
      },
      itemCount: items.length,
    );
  }

  Widget addRemoveButton(
      IconData icon, Function(CartItemModel) onTap, CartItemModel item) {
    return GestureDetector(
      onTap: () => onTap(item),
      child: Container(
        height: 20.0,
        width: 20.0,
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(5.0),
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          color: whiteColor,
          size: 18.0,
        ),
      ),
    );
  }

  Widget removeIconButton(CartItemModel cartItem) {
    return GestureDetector(
      onTap: () {
        onRemoveTap(cartItem);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: blackColor,
            behavior: SnackBarBehavior.floating,
            duration: Duration(milliseconds: 1500),
            content: Text(
              "Removed from cart",
              style: semibold16White,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(fixPadding * 0.7),
        decoration: BoxDecoration(
          color: const Color(0xFFF7240D).withOpacity(0.2),
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(10.0),
          ),
        ),
        alignment: Alignment.center,
        child: Image.asset(
          "assets/icons/delete-icon.png",
          color: lightRedColor,
          height: 20.0,
          width: 20.0,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
