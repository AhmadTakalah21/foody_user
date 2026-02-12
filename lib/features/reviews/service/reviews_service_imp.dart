part of 'reviews_service.dart';

@Injectable(as: ReviewsService)
class ReviewsServiceImp implements ReviewsService {
  final dio = DioClient();

  @override
  Future<List<ReviewModel>> getReviews(String type, int id) async {
    try {
      final response = await dio.get("reviews?type=$type&id=$id");
      final reviewsJson = response.data["data"] as List;

      return List.generate(
        reviewsJson.length,
        (index) => ReviewModel.fromJson(
          reviewsJson[index] as Map<String, dynamic>,
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
}
