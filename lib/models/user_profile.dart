import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 2)
class UserProfile extends HiveObject {
  @HiveField(0)
  String displayName;

  @HiveField(1)
  String ageGroup;

  @HiveField(2)
  DateTime joinDate;

  @HiveField(3)
  int streak;

  @HiveField(4)
  bool anonymousMode;

  @HiveField(5)
  List<String> problemAreas;

  @HiveField(6)
  bool biometricEnabled; // ✅ ADD

  @HiveField(7)
  bool notificationsEnabled; // ✅ ADD

  @HiveField(8)
  bool darkMode; // ✅ ADD

  UserProfile({
    required this.displayName,
    required this.ageGroup,
    required this.joinDate,
    this.streak = 0,
    this.anonymousMode = false,
    this.problemAreas = const [],
    this.biometricEnabled = false,
    this.notificationsEnabled = true,
    this.darkMode = false,
  });

  String get initials {
    if (displayName.isEmpty) return 'U';
    final parts = displayName.split(' ');
    return parts.map((e) => e[0]).take(2).join().toUpperCase();
  }
}