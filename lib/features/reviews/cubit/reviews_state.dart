part of 'reviews_cubit.dart';

sealed class ReviewsState {}

final class ReviewsInitial extends ReviewsState {}

final class ReviewsLoading extends ReviewsState {}

final class ReviewsSuccess extends ReviewsState {
  final List<ReviewModel> reviews;

  ReviewsSuccess(this.reviews);
}

final class ReviewsEmpty extends ReviewsState {
  final String message;

  ReviewsEmpty(this.message);
}

final class ReviewsFail extends ReviewsState {
  final String error;

  ReviewsFail(this.error);
}
