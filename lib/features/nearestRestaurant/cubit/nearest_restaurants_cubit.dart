// nearest_restaurants_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/nearestRestaurant/service/nearest_restaurants_service.dart';
import '../model/restaurant_model.dart';

part 'nearest_restaurants_state.dart';

@injectable
class NearestRestaurantsCubit extends Cubit<NearestRestaurantsState> {
  NearestRestaurantsCubit(this.nearestRestaurantsService)
      : super(NearestRestaurantsInitial());

  final NearestRestaurantsService nearestRestaurantsService;

  RestaurantResponseModel? responseModel;
  List<RestaurantModel> allRestaurants = [];
  int currentPage = 1;
  bool isLastPage = false;
  bool isLoading = false;
  bool hasMore = true;
  int page = 1;

  Future<void> getNearestRestaurants({bool isRefresh = false}) async {
    if (isLoading || isLastPage) return;
    isLoading = true;

    if (isRefresh) {
      currentPage = 1;
      isLastPage = false;
      allRestaurants.clear();
    }

    if (currentPage == 1) emit(NearestRestaurantsLoading());

    try {
      final response = await nearestRestaurantsService.getNearestRestaurants(page: currentPage);
      responseModel = response;

      final newData = response.data;

      if (newData.isEmpty && currentPage == 1) {
        emit(NearestRestaurantsEmpty("no_restaurants"));
      } else {
        allRestaurants.addAll(newData);
        currentPage++;

        final pagination = response.pagination.pagination;
        if (pagination.currentPage == pagination.lastPage) {
          isLastPage = true;
        }

        emit(NearestRestaurantsSuccess(
          restaurants: List.from(allRestaurants),
          hasMore: !isLastPage,
        ));
      }
    } catch (e) {
      emit(NearestRestaurantsFail(e.toString()));
    }

    isLoading = false;
  }

  void resetPagination() {
    page = 1;
    hasMore = true;
    isLoading = false;
    allRestaurants.clear();
  }
}
