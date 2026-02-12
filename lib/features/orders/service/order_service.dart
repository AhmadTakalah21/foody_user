
import 'package:injectable/injectable.dart';

import '../../../global/dio/dio_client.dart';
import '../model/order_response_model.dart';

part 'order_service_imp.dart';

abstract class OrderService {
  Future<OrdersResponseModel> getOrders({
    String? type,
    String? status,
    String? fromDate,
    String? toDate,
    int page,
  });
}

