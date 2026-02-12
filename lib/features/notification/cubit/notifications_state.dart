part of 'notifications_cubit.dart';

sealed class NotificationsState {}

final class NotificationsInitial extends NotificationsState {}

final class NotificationsLoading extends NotificationsState {}

final class NotificationsSuccess extends NotificationsState {
  final List<NotificationModel> notifications;

  NotificationsSuccess(this.notifications);
}

final class NotificationsEmpty extends NotificationsState {
  final String message;

  NotificationsEmpty(this.message);
}

final class NotificationsFail extends NotificationsState {
  final String error;

  NotificationsFail(this.error);
}
