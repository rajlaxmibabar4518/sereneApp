import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

import '../models/mood_entry.dart';
import '../models/journal_entry.dart';
import '../models/user_profile.dart';

const _uuid = Uuid();

// ================= AppProvider =================
class AppProvider extends ChangeNotifier {
  int _currentTab = 0;
  int get currentTab => _currentTab;

  void setTab(int index) {
    _currentTab = index;
    notifyListeners();
  }
}

// ================= MoodProvider =================
class MoodProvider extends ChangeNotifier {
  final _box = Hive.box<MoodEntry>('moods');

  String _selectedEmoji = '😊';
  String _selectedLabel = 'Good';
  int _intensity = 5;
  List<String> _selectedTags = [];

  String get selectedEmoji => _selectedEmoji;
  String get selectedLabel => _selectedLabel;
  int get intensity => _intensity;
  List<String> get selectedTags => _selectedTags;

  List<MoodEntry> get allEntries =>
      _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));

  // ✅ FIX: todayEntry
  MoodEntry? get todayEntry {
    final today = DateTime.now();
    try {
      return allEntries.firstWhere((e) =>
      e.date.year == today.year &&
          e.date.month == today.month &&
          e.date.day == today.day);
    } catch (_) {
      return null;
    }
  }

  void selectMood(String emoji, String label) {
    _selectedEmoji = emoji;
    _selectedLabel = label;
    notifyListeners();
  }

  void setIntensity(int value) {
    _intensity = value;
    notifyListeners();
  }

  void toggleTag(String tag) {
    if (_selectedTags.contains(tag)) {
      _selectedTags.remove(tag);
    } else {
      _selectedTags.add(tag);
    }
    notifyListeners();
  }

  Future<void> saveMood({String? note}) async {
    final entry = MoodEntry(
      id: _uuid.v4(),
      date: DateTime.now(),
      emoji: _selectedEmoji,
      label: _selectedLabel,
      intensity: _intensity,
      tags: List.from(_selectedTags),
      note: note,
    );
    await _box.add(entry);
    notifyListeners();
  }

  // ✅ FIX: chartData
  List<ChartData> get chartData {
    final days = List.generate(
        7, (i) => DateTime.now().subtract(Duration(days: 6 - i)));

    return days.map((day) {
      MoodEntry? entry;
      try {
        entry = allEntries.firstWhere((e) =>
        e.date.year == day.year &&
            e.date.month == day.month &&
            e.date.day == day.day);
      } catch (_) {
        entry = null;
      }

      return ChartData(
        day: ['M', 'T', 'W', 'T', 'F', 'S', 'S'][day.weekday - 1],
        value: entry?.moodScore.toDouble() ?? 0,
        hasData: entry != null,
      );
    }).toList();
  }
}

// ✅ REQUIRED CLASS
class ChartData {
  final String day;
  final double value;
  final bool hasData;

  ChartData({
    required this.day,
    required this.value,
    required this.hasData,
  });
}

// ================= JournalProvider =================
class JournalProvider extends ChangeNotifier {
  final _box = Hive.box<JournalEntry>('journals');

  String _currentSentiment = 'neutral';

  String get currentSentiment => _currentSentiment;

  List<JournalEntry> get allEntries =>
      _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));

  void analyzeSentiment(String text) {
    if (text.contains('happy')) {
      _currentSentiment = 'positive';
    } else if (text.contains('sad')) {
      _currentSentiment = 'negative';
    } else {
      _currentSentiment = 'neutral';
    }
    notifyListeners();
  }

  Future<void> saveEntry(String content, {String? moodEmoji}) async {
    final entry = JournalEntry(
      id: _uuid.v4(),
      date: DateTime.now(),
      content: content,
      sentiment: _currentSentiment,
      moodEmoji: moodEmoji ?? '😊',
    );
    await _box.add(entry);
    notifyListeners();
  }

  Future<void> deleteEntry(String id) async {
    final list = _box.values.toList();
    final index = list.indexWhere((e) => e.id == id);
    if (index >= 0) {
      await _box.deleteAt(index);
    }
    notifyListeners();
  }
}

// ================= UserProvider =================
class UserProvider extends ChangeNotifier {
  final _box = Hive.box<UserProfile>('profile');

  UserProfile get profile {
    if (_box.isEmpty) {
      final def = UserProfile(
        displayName: 'User',
        ageGroup: '21-25',
        joinDate: DateTime.now(),
        biometricEnabled: false,
        notificationsEnabled: true,
      );
      _box.add(def);
      return def;
    }
    return _box.getAt(0)!;
  }

  Future<void> incrementStreak() async {
    final p = profile;
    p.streak++;
    await _box.putAt(0, p);
    notifyListeners();
  }

  // ✅ FIX
  Future<void> toggleBiometric() async {
    final p = profile;
    p.biometricEnabled = !p.biometricEnabled;
    await _box.putAt(0, p);
    notifyListeners();
  }

  // ✅ FIX
  Future<void> toggleNotifications() async {
    final p = profile;
    p.notificationsEnabled = !p.notificationsEnabled;
    await _box.putAt(0, p);
    notifyListeners();
  }
}

// ================= ReliefProvider =================
class ReliefProvider extends ChangeNotifier {
  int _affirmationIndex = 0;
  String? _playingTrack;

  int get affirmationIndex => _affirmationIndex;
  String? get playingTrack => _playingTrack;

  static const affirmations = [
    "You are strong 💪",
    "You are enough 🌸",
    "Stay calm and breathe 🌿",
  ];

  static const meditationSessions = [
    {'title': 'Relax', 'duration': '5 min'},
  ];

  static const musicTracks = [
    {'name': 'Rain', 'duration': '10 min'},
  ];

  void nextAffirmation() {
    _affirmationIndex =
        (_affirmationIndex + 1) % affirmations.length;
    notifyListeners();
  }

  void playTrack(String name) {
    _playingTrack = name;
    notifyListeners();
  }
}