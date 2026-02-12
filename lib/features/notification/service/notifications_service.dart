import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/notification/cubit/notifications_cubit.dart';
import 'package:pn_fl_foody_user/global/dio/dio_client.dart';

import '../model/notification_model.dart';

part 'notifications_service_imp.dart';

abstract class NotificationsService {
  Future<List<NotificationModel>> getNotifications();
  Future<void> deleteNotification(String id);
}
