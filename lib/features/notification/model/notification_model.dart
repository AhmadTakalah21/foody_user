class NotificationModel {
  final String id;
  final String title;
  final String body;
  final bool isFoodNotification;
  final String type;
  final DateTime createdAt;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.isFoodNotification,
    required this.type,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      isFoodNotification: json['isFoodNotification'] ?? false,
      type: json['type'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'isFoodNotification': isFoodNotification,
      'type': type,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
