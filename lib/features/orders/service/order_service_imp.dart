part of 'order_service.dart';

@Injectable(as: OrderService)
class OrderServiceImp implements OrderService {
  final dio = DioClient();

  Future<OrdersResponseModel> getOrders({
    String? type,
    String? status,
    String? fromDate,
    String? toDate,
    int page = 1,
  }) async {
    try {
      final response = await dio.get(
        '/order/index',
        queries: {
          'type': type,
          'status': status,
          'from_date': fromDate,
          'to_date': toDate,
          'page': page,
        }..removeWhere((key, value) => value == null),
      );

      return OrdersResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
