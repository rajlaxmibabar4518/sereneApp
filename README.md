# 🌸 Serene — Women's Wellness App

A complete Flutter app focused on mental health, mood tracking, journaling,
stress relief, government schemes awareness, and career support for women aged 16–35.

---

## 📁 Project Structure

```
serene_app/
├── lib/
│   ├── main.dart                    ← App entry point, Hive init, providers
│   ├── models/
│   │   ├── mood_entry.dart          ← Mood data model + Hive adapter
│   │   ├── journal_entry.dart       ← Journal data model + Hive adapter
│   │   ├── user_profile.dart        ← User profile model + Hive adapter
│   │   └── scheme.dart              ← Government scheme model + all 8 schemes
│   ├── utils/
│   │   ├── app_theme.dart           ← Full theme: colors, gradients, text styles
│   │   ├── providers.dart           ← AppProvider, MoodProvider, JournalProvider,
│   │   │                               UserProvider, ReliefProvider
│   │   ├── helpers.dart             ← Utility functions, helplines, tips
│   │   └── notifications.dart       ← Local notification service
│   ├── screens/
│   │   ├── splash_screen.dart       ← Animated splash with entry options
│   │   ├── main_shell.dart          ← Bottom nav shell with 5 tabs
│   │   ├── dashboard_screen.dart    ← Home: greeting, mood quick-log, tools, chart
│   │   ├── mood_screen.dart         ← Mood emoji, intensity, tags, chart, save
│   │   ├── journal_screen.dart      ← Write/read journal with sentiment analysis
│   │   ├── relief_screen.dart       ← Breathing (4-7-8), affirmations, music, meditation
│   │   ├── schemes_screen.dart      ← 8 gov schemes, filters by category + age
│   │   ├── profile_screen.dart      ← Profile, stats, wellness report, settings
│   │   ├── health_screen.dart       ← PCOS, menstrual health, breast check, etc.
│   │   └── career_screen.dart       ← Free courses, resume tips, interview prep
│   └── widgets/
│       ├── mood_chart_widget.dart   ← Animated bar chart for mood data
│       └── common_widgets.dart      ← GradientButton, EmptyState, ShimmerBox, etc.
├── android/
│   └── app/src/main/AndroidManifest.xml  ← Permissions (biometric, notifications)
├── pubspec.yaml                     ← All dependencies
└── README.md                        ← This file
```

---

## 🚀 Setup & Run

### Prerequisites
- Flutter SDK 3.0+ installed
- Android Studio or VS Code with Flutter extension
- Android emulator or physical device (Android 5.0+ / iOS 12+)

### Steps

```bash
# 1. Clone / extract this project
cd serene_app

# 2. Get all packages
flutter pub get

# 3. Run the app
flutter run

# 4. Build release APK
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk

# 5. Build App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS Setup (Mac only)
```bash
cd ios && pod install && cd ..
flutter run -d iphone
```

---

## 🎨 Features Implemented

### ✅ All 10 Features
| Feature | Status | Details |
|---------|--------|---------|
| Mood Tracking | ✅ | Emoji selector, intensity slider, tags, 7-day chart |
| Private Journal | ✅ | Write, voice note, real-time sentiment analysis, delete |
| Stress Relief | ✅ | 4-7-8 breathing animation, affirmations, music, meditation, crisis |
| Anonymous Support | ✅ | Crisis helplines sheet, anonymous mode toggle |
| Gov Schemes | ✅ | 8 schemes with filter by category & age group, expandable detail |
| Career & Skills | ✅ | 6 free courses, resume tips, interview prep |
| Health Awareness | ✅ | PCOS, menstrual, breast check, pregnancy, sleep |
| Wellness Dashboard | ✅ | Score ring, weekly chart, insights, stats |
| Smart Notifications | ✅ | Local notification service, smart messages |
| Privacy Protection | ✅ | Biometric toggle, anonymous mode, encrypted storage (Hive) |

### ✅ Reinforcement Features
- 🔥 Streak counter with celebration
- ✨ Real-time sentiment analysis in journal
- 💬 Personalised wellness tips based on mood
- 🏆 Age-group personalisation for schemes
- 🎉 Animated celebration on streak/save
- Toast confirmations for every action

---

## 📦 Key Dependencies
| Package | Use |
|---------|-----|
| `provider` | State management |
| `hive_flutter` | Local encrypted storage |
| `google_fonts` | DM Sans + Playfair Display |
| `local_auth` | Biometric authentication |
| `flutter_local_notifications` | Daily wellness reminders |
| `fl_chart` | Mood trend charts |
| `animate_do` | Entry animations |
| `uuid` | Unique IDs for entries |
| `intl` | Date formatting |

---

## 🎨 Color Palette
| Name | Hex | Used for |
|------|-----|---------|
| Rose | `#E8637A` | Primary, buttons, mood |
| Lavender | `#7B6EA8` | Mood screen, secondary |
| Sage | `#5A8A6B` | Journal, schemes, health |
| Peach | `#E8956A` | Streaks, notifications |
| Sky | `#4A90C4` | Health, education |
| Cream | `#FEFAF7` | App background |

---

## 🔒 Privacy & Security
- All data stored locally using **Hive** (encrypted key-value store)
- No data sent to any server
- Biometric lock available
- Anonymous mode hides name/photo
- Journal entries deletable at any time

---

## 📱 Supported Platforms
- ✅ Android 5.0+ (API 21+)
- ✅ iOS 12+
- ✅ Responsive layout (works on all screen sizes)

---

## 🤝 Credits
Built with Flutter 💙 | Designed for women's wellness 🌸
