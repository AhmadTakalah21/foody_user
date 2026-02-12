import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/foodDetail/cubit/food_detail_cubit.dart';
import 'package:pn_fl_foody_user/features/reviews/service/reviews_service.dart';

import '../../restaurantDetail/model/restaurant_details_model.dart';

part 'reviews_state.dart';

@injectable
class ReviewsCubit extends Cubit<ReviewsState> {
  ReviewsCubit(this.reviewsService, this.reviews) : super(ReviewsInitial());
  final ReviewsService reviewsService;
  final List<ReviewModel> reviews ;

  Future<void> getReviews(String type, int id) async {
    emit(ReviewsLoading());
    try {
      // TODO implement
      //final reviews = await reviewsService.getReviews(type, id);
      if (reviews.isEmpty) {
        emit(ReviewsEmpty("no_reviews"));
      } else {
        emit(ReviewsSuccess(reviews));
      }
    } catch (e) {
      emit(ReviewsFail(e.toString()));
    }
  }
}
