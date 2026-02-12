import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:injectable/injectable.dart';
import '../../model/rating_post_model.dart';
import '../../service/rating_service.dart';

part 'rating_state.dart';

@injectable
class RatingCubit extends Cubit<RatingState> {
  final RatingService ratingService;

  late final int restaurantId;
  late final String restaurantName;
  late final String restaurantAddress;
  String? restaurantImage;

  RatingCubit(this.ratingService) : super(RatingInitial());

  void setRestaurantInfo({
    required int id,
    required String name,
    required String address,
    String? image,
  }) {
    restaurantId = id;
    restaurantName = name;
    restaurantAddress = address;
    restaurantImage = image;
  }

  Future<void> submitRating(RatePostModel model) async {
    emit(RatingLoading());
    try {
      await ratingService.storeRate(model);
      emit(RatingSuccess());
    } catch (e) {
      emit(RatingFailure(e.toString()));
    }
  }
}
