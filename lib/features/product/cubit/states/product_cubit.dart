import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:injectable/injectable.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../service/product_service.dart';
import '../../model/product_model.dart';
part 'product_state.dart';

@injectable
class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this._service) : super(ProductInitial());

  final ProductService _service;

  final List<ProductModel> _products = [];
  int _currentPage = 1;
  final int _perPage = 10;
  bool _hasMore = true;
  bool _isFetching = false;
  bool get hasReachedEnd => !_hasMore;


  Future<void> fetchProducts({
    int? categoryId,
    int? restaurantId,
    int? supCategoryId,
    bool isRefresh = false,
  }) async {
    if (_isFetching) return;

    if (isRefresh) {
      _products.clear();
      _currentPage = 1;
      _hasMore = true;
      emit(ProductLoading());
    }

    if (!_hasMore) return;

    _isFetching = true;

    try {
      final newProducts = await _service.getProducts(
        categoryId: categoryId,
        restaurantId: restaurantId,
        supCategoryId: supCategoryId,
        page: _currentPage,
        perPage: _perPage,
      );

      if (isClosed) return;

      if (newProducts.length < _perPage) {
        _hasMore = false;
      }

      _products.addAll(newProducts);
      _currentPage++;

      if (_products.isEmpty) {
        emit(ProductEmpty("no_products".tr()));
      } else {
        emit(ProductSuccess(List.from(_products), hasMore: _hasMore));
      }
    } catch (e) {
      emit(ProductFail(e.toString()));
    } finally {
      _isFetching = false;
    }
  }

  void reset() {
    _products.clear();
    _currentPage = 1;
    _hasMore = true;
    _isFetching = false;
  }
}
