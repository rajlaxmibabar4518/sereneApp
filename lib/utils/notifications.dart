import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: false,
    );
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );
    _initialized = true;
  }

  static Future<void> scheduleDailyReminder() async {
    const androidDetails = AndroidNotificationDetails(
      'serene_daily', 'Daily Wellness',
      channelDescription: 'Daily mood check-in reminder',
      importance: Importance.high,
      priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails();
    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _plugin.periodicallyShow(
      1,
      '🌸 How are you feeling today?',
      'Take a moment to log your mood and journal your thoughts.',
      RepeatInterval.daily,
      details,
    );
  }

  static Future<void> showWellnessTip(String tip) async {
    const androidDetails = AndroidNotificationDetails(
      'serene_tips', 'Wellness Tips',
      channelDescription: 'Personalized wellness tips',
      importance: Importance.defaultImportance,
    );
    const details = NotificationDetails(
        android: androidDetails, iOS: const DarwinNotificationDetails());

    await _plugin.show(
      2, '💡 Wellness tip for you', tip, details,
    );
  }

  static Future<void> cancelAll() async => _plugin.cancelAll();

  static final _smartMessages = [
    'You seem stressed this week. Try a breathing exercise 💙',
    'Take a moment to write your feelings today 📝',
    'New government scheme available for women — check it out! 🏛',
    'Remember: rest is not laziness. You deserve a break 🌸',
    'Your 7-day streak is amazing! Keep going 🔥',
    'Have you tried today\'s affirmation? ✨',
    'A 5-minute gratitude practice can shift your entire day 🙏',
  ];

  static String get randomSmartMessage =>
      _smartMessages[DateTime.now().second % _smartMessages.length];
}
