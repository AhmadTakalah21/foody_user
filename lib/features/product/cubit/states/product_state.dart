part of 'product_cubit.dart';

@immutable
abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<ProductModel> products;
  final bool hasMore;

  ProductSuccess(this.products, {this.hasMore = true});
}


class ProductEmpty extends ProductState {
  final String message;
  ProductEmpty(this.message);
}

class ProductFail extends ProductState {
  final String error;
  ProductFail(this.error);
}
