import 'package:hive/hive.dart';
import 'package:flutter/material.dart';

part 'journal_entry.g.dart';

@HiveType(typeId: 1)
class JournalEntry extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  String content;

  @HiveField(3)
  String sentiment;

  @HiveField(4)
  String moodEmoji; // ✅ ADD THIS

  JournalEntry({
    required this.id,
    required this.date,
    required this.content,
    required this.sentiment,
    this.moodEmoji = '😊',
  });

  // ✅ UI helpers
  String get sentimentLabel => sentiment;

  String get sentimentIcon {
    switch (sentiment) {
      case 'positive':
        return '😊';
      case 'negative':
        return '😔';
      default:
        return '😐';
    }
  }

  Color get sentimentColor {
    switch (sentiment) {
      case 'positive':
        return Colors.green;
      case 'negative':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  String get preview =>
      content.length > 60 ? content.substring(0, 60) + '...' : content;
}