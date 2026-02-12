import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/restaurantDetail/model/restaurant_details_model.dart';
import 'package:pn_fl_foody_user/features/restaurantDetail/service/restaurant_details_service.dart';

part 'restaurant_details_state.dart';

@injectable
class RestaurantDetailsCubit extends Cubit<RestaurantDetailsState> {
  final RestaurantDetailsService restaurantDetailsService;

  RestaurantDetailsCubit(this.restaurantDetailsService)
      : super(RestaurantDetailsInitial());

  RestaurantDetailsModel? restaurantDetails;

  Future<void> getRestaurantDetails(int id) async {
    emit(RestaurantDetailsLoading());
    try {
      final data = await restaurantDetailsService.getRestaurantDetails(id);
      restaurantDetails = data;
      emit(RestaurantDetailsSuccess(data));
    } catch (e) {
      emit(RestaurantDetailsFail(e.toString()));
    }
  }
}
