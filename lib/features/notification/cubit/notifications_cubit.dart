import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/notification/model/notification_model.dart';
import 'package:pn_fl_foody_user/features/notification/service/notifications_service.dart';

part 'notifications_state.dart';

@injectable
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this.notificationsService) : super(NotificationsInitial());

  final NotificationsService notificationsService;

  Future<void> getNotifications(String type) async {
    emit(NotificationsLoading());
    try {
      final allNotifications = await notificationsService.getNotifications();

      final filtered = allNotifications.where((n) => n.type == type).toList();

      if (filtered.isEmpty) {
        emit(NotificationsEmpty("no_notifications".tr()));
      } else {
        emit(NotificationsSuccess(filtered));
      }
    } catch (e) {
      emit(NotificationsFail(e.toString()));
    }
  }

  Future<void> removeNotification(String notificationId, String type) async {
    try {
      await notificationsService.deleteNotification(notificationId);
      await getNotifications(type);
    } catch (e) {
      emit(NotificationsFail(e.toString()));
    }
  }
}
