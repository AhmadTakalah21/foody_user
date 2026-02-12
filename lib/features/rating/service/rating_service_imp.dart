part of 'rating_service.dart';

@Injectable(as: RatingService)
class RatingServiceImp implements RatingService {
  final dio = DioClient();

  @override
  Future<void> storeRate(RatePostModel model) async {
    try {
      final response = await dio.post(
        '/rates/create',
        data: FormData.fromMap(model.toJson()),
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
        ),
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        return;
      } else {
        throw response.data['message'] ?? 'Failed to store rating';
      }
    } catch (e) {
      rethrow;
    }
  }
}
