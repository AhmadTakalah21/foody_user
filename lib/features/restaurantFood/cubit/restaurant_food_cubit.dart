import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/home/model/category_model.dart';
import 'package:pn_fl_foody_user/features/home/service/home_service.dart';
import '../../product/service/product_service.dart';
import '../../product/model/product_model.dart';


part 'restaurant_food_state.dart';

@injectable
class RestaurantFoodCubit extends Cubit<RestaurantFoodState> {
  RestaurantFoodCubit(this.homeService, this.productService)
      : super(RestaurantFoodInitial());

  final HomeService homeService;
  final ProductService productService;

  List<FoodCategoryModel> foodCategories = [];

  Future<void> loadCategoriesAndFoods(int restaurantId) async {
    emit(RestaurantFoodLoading());
    try {
      final categories = await homeService.getCategories(restaurantId: restaurantId);
      final List<FoodCategoryModel> loadedData = [];

      for (final category in categories) {
        final items = await productService.getProducts(
          restaurantId: restaurantId,
          categoryId: category.id,
        );
        loadedData.add(FoodCategoryModel(category: category, foods: items));
      }

      foodCategories = loadedData;
      emit(RestaurantFoodSuccess(foodCategories));
    } catch (e) {
      emit(RestaurantFoodFail(e.toString()));
    }
  }

  void getFoods(int categoryId) {
    final selected = foodCategories.firstWhere(
          (e) => e.category.id == categoryId,
      orElse: () => FoodCategoryModel(category: CategoryModel(id: 0, name: ""), foods: []),
    );

    emit(RestaurantFoodSuccess([selected]));
  }
}

class FoodCategoryModel {
  final CategoryModel category;
  final List<ProductModel> foods;
  final List<CategoryModel> subCategories;

  FoodCategoryModel({
    required this.category,
    this.foods = const [],
    this.subCategories = const [],
  });
  }
