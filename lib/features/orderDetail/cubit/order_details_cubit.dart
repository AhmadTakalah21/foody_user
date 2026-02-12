// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'dart:convert';
//
// import 'package:bloc/bloc.dart';
// import 'package:injectable/injectable.dart';
//
// import 'package:pn_fl_foody_user/features/cart/cubit/cart_cubit.dart';
// import 'package:pn_fl_foody_user/features/orderDetail/service/order_details_service.dart';
//
// import '../../cart/model/cart_model.dart';
//
// part 'order_details_state.dart';
//
// @injectable
// class OrderDetailsCubit extends Cubit<OrderDetailsState> {
//   OrderDetailsCubit(this.orderDetailsService) : super(OrderDetailsInitial());
//   final OrderDetailsService orderDetailsService;
//
//   final items = [
//     CartItemModel(
//       item: ItemModel(
//         id: 1,
//         price: 100.00,
//         image: "image",
//         name: "Veg Sandwich",
//         restaurant: "restaurant",
//         rate: 4.0,
//         isFavorite: false
//       ),
//       count: 1,
//     ),
//     CartItemModel(
//       item: ItemModel(
//         id: 2,
//         price: 100.00,
//         image: "image",
//         name: "Veg Frankie",
//         restaurant: "restaurant",
//         rate: 4.0,
//         isFavorite: false
//       ),
//       count: 2,
//     ),
//     CartItemModel(
//       item: ItemModel(
//         id: 3,
//         price: 100.00,
//         image: "image",
//         name: "Margherita Pizza",
//         restaurant: "restaurant",
//         rate: 4.0,
//         isFavorite: false
//       ),
//       count: 1,
//     ),
//   ];
//
//   late final orderDetails = OrderDetailsModel(
//     id: 1,
//     name: "Marine Rise Restaurant",
//     orderId: "CCA123456854",
//     status: "Preparing",
//     items: items,
//     totalPrice: 32.00,
//     totalAmount: 24.00,
//     serviceTax: 2.00,
//     deliveryPrice: 1.00,
//     address: "76A England Street,Church...",
//     username: "Beatrice Owner",
//     phone: "+1(454)34211432",
//   );
//
//   Future<void> getOrderDetails(int orderId) async {
//     emit(OrderDetailsLoading());
//     try {
//       // TODO implement service
//       //final orderDetails = await orderDetailsService.getOrderDetails(orderId);
//       emit(OrderDetailsSuccess(orderDetails));
//     } catch (e) {
//       emit(OrderDetailsFail(e.toString()));
//     }
//   }
// }
//
// class OrderDetailsModel {
//   OrderDetailsModel({
//     required this.id,
//     required this.name,
//     required this.orderId,
//     required this.status,
//     required this.items,
//     required this.totalPrice,
//     required this.totalAmount,
//     required this.serviceTax,
//     required this.deliveryPrice,
//     required this.address,
//     required this.username,
//     required this.phone,
//   });
//   final int id;
//   final String name;
//   final String orderId;
//   final String status;
//   final List<CartItemModel> items;
//   final double totalPrice;
//   final double totalAmount;
//   final double serviceTax;
//   final double deliveryPrice;
//   final String address;
//   final String username;
//   final String phone;
//
//   Map<String, dynamic> toJson() {
//     return <String, dynamic>{
//       'id': id,
//       'name': name,
//       'orderId': orderId,
//       'status': status,
//       'items': items.map((item) => item.toJson()).toList(),
//       'totalAmount': totalAmount,
//       'totalPrice': totalPrice,
//       'serviceTax': serviceTax,
//       'deliveryPrice': deliveryPrice,
//       'address': address,
//       'username': username,
//       'phone': phone,
//     };
//   }
//
//   factory OrderDetailsModel.fromJson(Map<String, dynamic> map) {
//     final items = map['items'] as List;
//     return OrderDetailsModel(
//       id: map['id'] as int,
//       name: map['name'] as String,
//       orderId: map['orderId'] as String,
//       status: map['status'] as String,
//       items: List.generate(
//         items.length,
//         (index) => CartItemModel.fromJson(
//           items[index] as Map<String, dynamic>,
//         ),
//       ),
//       totalPrice: map['totalPrice'] as double,
//       totalAmount: map['totalAmount'] as double,
//       serviceTax: map['serviceTax'] as double,
//       deliveryPrice: map['deliveryPrice'] as double,
//       address: map['address'] as String,
//       username: map['username'] as String,
//       phone: map['phone'] as String,
//     );
//   }
//
//   @override
//   String toString() => json.encode(toJson());
//
//   factory OrderDetailsModel.fromString(String source) =>
//       OrderDetailsModel.fromJson(json.decode(source));
// }
