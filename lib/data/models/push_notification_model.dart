enum PushNotificationType {
  promotional,
  alert,
  credit,
  debit,
  dailycheckin,
  unknown,
}

class PushNotificationModel {
  final String title;
  final String body;
  final PushNotificationType type;
  final Map<String, dynamic>? data;

  PushNotificationModel({
    required this.title,
    required this.body,
    required this.type,
    this.data,
  });

  factory PushNotificationModel.fromJson(Map<dynamic, dynamic> json) {
    return PushNotificationModel(
      title: json['title'] as String,
      body: json['body'] as String,
      type: PushNotificationType.values.firstWhere(
        (e) => e.toString() == 'PushNotificationType.${json['type']}',
        orElse: () => PushNotificationType.alert,
      ),
      data: json['data'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
      'type': type.toString().split('.').last,
      'data': data,
    };
  }
}
