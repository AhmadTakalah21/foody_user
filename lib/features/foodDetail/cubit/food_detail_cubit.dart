import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../product/model/product_model.dart';

part 'food_detail_state.dart';

@injectable
class FoodDetailCubit extends Cubit<FoodDetailState> {
  FoodDetailCubit() : super(FoodDetailInitial());

  late ProductModel product;

  void loadProductDetails(ProductModel? selectedProduct) {
    emit(ItemDetailsLoading());

    try {
      if (selectedProduct == null) {
        throw Exception("المنتج غير موجود");
      }

      product = selectedProduct;
      emit(ItemDetailsSuccess(product));
    } catch (e) {
      emit(ItemDetailsFail(e.toString()));
    }
  }

}
