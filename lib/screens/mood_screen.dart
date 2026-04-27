import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/providers.dart';
import '../utils/helpers.dart';
import '../widgets/mood_chart_widget.dart';

class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _MoodHeader(),
              const _EmojiSelector(),
              const _IntensitySlider(),
              const _TagSelector(),
              const _WeeklyChart(),
              const _SaveButton(),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoodHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: const BoxDecoration(
        color: AppTheme.lavLight,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mood Tracker', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 6),
          Text('How are you feeling today?',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.textMid)),
        ],
      ),
    );
  }
}

class _EmojiSelector extends StatelessWidget {
  const _EmojiSelector();

  static const _moods = [
    {'emoji': '😄', 'label': 'Great'},
    {'emoji': '😊', 'label': 'Good'},
    {'emoji': '😐', 'label': 'Okay'},
    {'emoji': '😔', 'label': 'Low'},
    {'emoji': '😰', 'label': 'Anxious'},
    {'emoji': '😤', 'label': 'Angry'},
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<MoodProvider>();
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: AppTheme.border),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceAround,
        spacing: 8,
        runSpacing: 12,
        children: _moods.map((m) {
          final isSelected = prov.selectedLabel == m['label'];
          return GestureDetector(
            onTap: () => context.read<MoodProvider>().selectMood(m['emoji']!, m['label']!),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.lavLight : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(fontSize: isSelected ? 38 : 32),
                    child: Text(m['emoji']!),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    m['label']!,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                      color: isSelected ? AppTheme.lavender : AppTheme.textLight,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _IntensitySlider extends StatelessWidget {
  const _IntensitySlider();

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<MoodProvider>();
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Intensity level', style: Theme.of(context).textTheme.labelLarge),
              Text('${prov.intensity} / 10', style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.lavender, fontWeight: FontWeight.w600,
              )),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: List.generate(10, (i) {
              final isActive = i < prov.intensity;
              return Expanded(
                child: GestureDetector(
                  onTap: () => context.read<MoodProvider>().setIntensity(i + 1),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    height: 8,
                    decoration: BoxDecoration(
                      color: isActive ? AppTheme.lavender : AppTheme.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppTheme.lavender,
              inactiveTrackColor: AppTheme.border,
              thumbColor: AppTheme.lavender,
              overlayColor: AppTheme.lavender.withOpacity(0.12),
              trackHeight: 4,
            ),
            child: Slider(
              value: prov.intensity.toDouble(),
              min: 1,
              max: 10,
              divisions: 9,
              onChanged: (v) => context.read<MoodProvider>().setIntensity(v.round()),
            ),
          ),
        ],
      ),
    );
  }
}

class _TagSelector extends StatelessWidget {
  const _TagSelector();

  static const _tags = [
    'Work stress', 'Family', 'Relationship', 'Health',
    'Sleep', 'Financial', 'Studies', 'Body image',
    'Social media', 'Hormones', 'Loneliness', 'Purpose',
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<MoodProvider>();
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("What's influencing you?", style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _tags.map((tag) {
              final isSelected = prov.selectedTags.contains(tag);
              return GestureDetector(
                onTap: () => context.read<MoodProvider>().toggleTag(tag),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.lavLight : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? AppTheme.lavender : AppTheme.border,
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                      color: isSelected ? AppTheme.lavender : AppTheme.textMid,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _WeeklyChart extends StatelessWidget {
  const _WeeklyChart();

  @override
  Widget build(BuildContext context) {
    final data = context.watch<MoodProvider>().chartData;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Past 7 days', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 14),
          MoodChartWidget(data: data),
        ],
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  const _SaveButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppTheme.lavender),
          onPressed: () async {
            await context.read<MoodProvider>().saveMood();
            await context.read<UserProvider>().incrementStreak();
            if (context.mounted) {
              AppHelpers.showSnackBar(context, 'Mood saved! Stay strong 🌸', color: AppTheme.lavender);
            }
          },
          child: const Text('Save today\'s mood ✓'),
        ),
      ),
    );
  }
}
