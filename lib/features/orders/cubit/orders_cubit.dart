import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../model/order_response_model.dart';
import '../service/order_service.dart';

part 'orders_state.dart';

@injectable
class OrdersCubit extends Cubit<OrdersState> {
  final OrderService _orderService;

  OrdersCubit(this._orderService) : super(OrdersInitial());

  int _currentPage = 1;
  bool _hasMore = true;
  bool _isLoading = false;
  List<OrderModel> _orders = [];

  Future<void> getOrders({
    required String type,
    String? status,
    String? fromDate,
    String? toDate,
    bool isRefresh = false,
  }) async {
    if (_isLoading) return;

    if (isRefresh) {
      _currentPage = 1;
      _hasMore = true;
      _orders.clear();
      emit(OrdersLoading());
    }

    if (!_hasMore) return;

    _isLoading = true;

    try {
      final result = await _orderService.getOrders(
        type: type,
        status: status,
        fromDate: fromDate,
        toDate: toDate,
        page: _currentPage,
      );

      final List<OrderModel> newOrders = result.data;

      if (newOrders.isEmpty && _orders.isEmpty) {
        emit(OrdersEmpty("no_orders".tr()));
      } else {
        _orders.addAll(newOrders);
        _hasMore = result.meta.currentPage < result.meta.totalPages;
        _currentPage++;
        emit(OrdersSuccess(List.from(_orders), hasMore: _hasMore));
      }
    } catch (e) {
      emit(OrdersFail(e.toString()));
    } finally {
      _isLoading = false;
    }
  }

  void reset() {
    _orders.clear();
    _currentPage = 1;
    _hasMore = true;
    _isLoading = false;
  }
}
