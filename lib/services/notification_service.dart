import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();

  static Future init() async {
    final android = AndroidInitializationSettings('@mipmap/ic_launcher');
    final settings = InitializationSettings(android: android);
    await _notifications.initialize(settings);
  }

  static Future showRunningTimer(String title, String body) async {
    final androidDetails = AndroidNotificationDetails(
      'timer_channel',
      'Timer Notifications',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: false,
    );

    final details = NotificationDetails(android: androidDetails);
    await _notifications.show(0, title, body, details);
  }

  static Future cancelAll() async => await _notifications.cancelAll();
}
