part of 'notifications_service.dart';

@Injectable(as: NotificationsService)
class NotificationsServiceImp implements NotificationsService {
  final dio = DioClient();

  @override
  Future<List<NotificationModel>> getNotifications({String? type}) async {
    try {
      final response = await dio.get(
        "/notification/index",
        queries: type != null ? {"type": type} : null,
      );

      final notificationsJson = response.data["data"] as List;
      return notificationsJson
          .map((json) => NotificationModel.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint("❌ Error loading notifications: $e");
      rethrow;
    }
  }


  @override
  Future<void> deleteNotification(String id) async {
    try {
      final response = await dio.delete("/notification/$id");

      if (response.statusCode != 200 || response.data['status'] != true) {
        throw Exception("Failed to delete notification");
      }
    } catch (e) {
      debugPrint("❌ Error deleting notification: $e");
      rethrow;
    }
  }
}
