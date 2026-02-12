// part of 'order_details_service.dart';
//
// @Injectable(as: OrderDetailsService)
// class OrderDetailsServiceImp implements OrderDetailsService {
//   final dio = DioClient();
//
//   // TODO implement api url
//
//   @override
//   Future<OrderDetailsModel> getOrderDetails(int orderId) async {
//     try {
//       final response = await dio.get("order_deatils?id=$orderId");
//       final orderJson = response.data["data"] as Map<String, dynamic>;
//
//       return OrderDetailsModel.fromJson(orderJson);
//     } catch (e) {
//       rethrow;
//     }
//   }
// }
