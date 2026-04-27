import 'package:hive/hive.dart';
import 'package:flutter/material.dart';

part 'mood_entry.g.dart';

@HiveType(typeId: 0)
class MoodEntry extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  String emoji;

  @HiveField(3)
  String label;

  @HiveField(4)
  int intensity;

  @HiveField(5)
  List<String> tags;

  @HiveField(6)
  String? note;

  MoodEntry({
    required this.id,
    required this.date,
    required this.emoji,
    required this.label,
    required this.intensity,
    required this.tags,
    this.note,
  });

  int get moodScore => intensity;

  // Optional: color for UI
  Color get moodColor {
    switch (label) {
      case 'Great':
        return Colors.green;
      case 'Good':
        return Colors.lightGreen;
      case 'Okay':
        return Colors.orange;
      case 'Low':
        return Colors.redAccent;
      case 'Anxious':
        return Colors.blue;
      case 'Angry':
        return Colors.deepOrange;
      default:
        return Colors.grey;
    }
  }
}