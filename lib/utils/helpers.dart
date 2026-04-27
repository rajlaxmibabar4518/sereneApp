import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'app_theme.dart';

class AppHelpers {
  // Format date for display
  static String formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) {
      if (date.hour < 12) return 'Today, ${DateFormat('h:mm a').format(date)}';
      return 'Today, ${DateFormat('h:mm a').format(date)}';
    }
    if (diff.inDays == 1) return 'Yesterday, ${DateFormat('h:mm a').format(date)}';
    if (diff.inDays < 7) return DateFormat('EEEE, h:mm a').format(date);
    return DateFormat('MMM d, y').format(date);
  }

  static String formatShortDate(DateTime date) {
    return DateFormat('MMM d').format(date);
  }

  // Greeting based on time
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  // Get motivational tip based on mood
  static String getTipForMood(String mood) {
    switch (mood) {
      case 'Anxious':
        return 'Try the 4-7-8 breathing exercise to calm your nervous system. You\'ve got this! 💙';
      case 'Low':
        return 'It\'s okay to not be okay. Be gentle with yourself today. Small steps matter. 🌸';
      case 'Angry':
        return 'Your feelings are valid. Try writing them out or stepping outside for fresh air. 🌿';
      case 'Great':
        return 'Wonderful! Channel this energy into gratitude journaling. Savor these moments! ✨';
      default:
        return 'Take a moment to breathe deeply. You are doing better than you think. 💗';
    }
  }

  // Wellness score calculation
  static double calculateWellnessScore(int moodAvg, int journalCount, int streak) {
    final moodScore = (moodAvg / 10) * 40;
    final journalScore = (journalCount.clamp(0, 7) / 7) * 30;
    final streakScore = (streak.clamp(0, 14) / 14) * 30;
    return moodScore + journalScore + streakScore;
  }

  // Show snackbar
  static void showSnackBar(BuildContext context, String message, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: color ?? AppTheme.textDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 80),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Random daily tip
  static String get dailyTip {
    final tips = [
      '"You don\'t have to be positive all the time. It\'s okay to feel sad, angry, or overwhelmed."',
      '"Rest is not laziness. Rest is how you heal and grow stronger."',
      '"Small consistent actions create lasting change. One day at a time."',
      '"Your mental health is as important as your physical health. Nurture both."',
      '"Asking for help is a sign of strength, not weakness."',
      '"You are enough, exactly as you are right now in this moment."',
      '"Every day you get up and try is a win worth celebrating."',
    ];
    return tips[DateTime.now().day % tips.length];
  }

  // Crisis helplines
  static const helplines = [
    {'name': 'iCall (TISS)', 'number': '9152987821', 'hours': 'Mon–Sat 8am–10pm', 'color': 0xFFE8637A},
    {'name': 'Vandrevala Foundation', 'number': '1860-2662-345', 'hours': '24×7 Free', 'color': 0xFF5A8A6B},
    {'name': 'Snehi', 'number': '044-24640050', 'hours': '8am–10pm', 'color': 0xFF7B6EA8},
    {'name': 'iCall Whatsapp', 'number': '9152987821', 'hours': 'Text support', 'color': 0xFF4A90C4},
  ];
}
