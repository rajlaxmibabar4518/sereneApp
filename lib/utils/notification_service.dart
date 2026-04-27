import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
  FlutterLocalNotificationsPlugin();

  // 🔔 INIT (call in main.dart)
  static Future<void> init() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(
      android: androidInit,
    );

    await _notifications.initialize(settings);
  }

  // 🔔 SIMPLE NOTIFICATION
  static Future<void> showNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'serene_channel',
      'Serene Notifications',
      channelDescription: 'Wellness reminders',
      importance: Importance.high,
      priority: Priority.high,
    );

    const details = NotificationDetails(android: androidDetails);

    await _notifications.show(
      0,
      'Serene 🌸',
      'Take a moment for yourself 💛',
      details,
    );
  }
}