import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../utils/helpers.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  static const _topics = [
    _HealthTopic(
      icon: '🩸', title: 'Menstrual Health',
      subtitle: 'Understanding your cycle',
      color: AppTheme.rose, bg: AppTheme.roseLight,
      content: [
        'A healthy menstrual cycle ranges from 21–35 days.',
        'Severe cramps (dysmenorrhea) are not "normal" — consult a doctor.',
        'Track your period with apps to identify irregularities.',
        'Iron-rich foods help replace blood loss during periods.',
        'Heating pads and light exercise can relieve cramps.',
        'Heavy bleeding (soaking a pad/tampon every hour) needs medical attention.',
      ],
    ),
    _HealthTopic(
      icon: '🔵', title: 'PCOS Awareness',
      subtitle: 'Polycystic Ovary Syndrome',
      color: AppTheme.lavender, bg: AppTheme.lavLight,
      content: [
        'PCOS affects 1 in 10 women of reproductive age in India.',
        'Symptoms: irregular periods, weight gain, acne, hair loss.',
        'Diagnosis: ultrasound + blood hormone tests.',
        'Lifestyle changes (diet + exercise) can significantly improve symptoms.',
        'Not all women with PCOS have cysts on their ovaries.',
        'PCOS is manageable — seek an endocrinologist or gynaecologist.',
      ],
    ),
    _HealthTopic(
      icon: '🎗', title: 'Breast Self-Check',
      subtitle: 'Monthly self-examination guide',
      color: AppTheme.peach, bg: AppTheme.peachLight,
      content: [
        'Perform self-exam 7–10 days after your period starts.',
        'Look for any lumps, dimpling, skin changes, or nipple discharge.',
        'Check both breasts and armpits in front of a mirror.',
        'Lie down and use fingers to feel the entire breast area.',
        'Any unusual change should be checked by a doctor promptly.',
        'Mammograms are recommended annually after age 40.',
      ],
    ),
    _HealthTopic(
      icon: '🤰', title: 'Pregnancy Mental Health',
      subtitle: 'Emotional wellness during pregnancy',
      color: AppTheme.sage, bg: AppTheme.sageLight,
      content: [
        'Mood swings in pregnancy are caused by hormonal changes.',
        'Prenatal depression affects ~10-15% of pregnant women.',
        'Don\'t dismiss anxiety — talk to your doctor or midwife.',
        'A strong support system significantly improves outcomes.',
        'Gentle yoga, meditation, and rest are beneficial.',
        'Postpartum depression (PPD) is a medical condition — seek help.',
      ],
    ),
    _HealthTopic(
      icon: '😴', title: 'Sleep & Mental Health',
      subtitle: 'Why rest is non-negotiable',
      color: AppTheme.sky, bg: AppTheme.skyLight,
      content: [
        'Women are 40% more likely to experience insomnia than men.',
        'Poor sleep worsens anxiety, depression, and mood disorders.',
        'Aim for 7–9 hours of uninterrupted sleep nightly.',
        'Avoid screens 1 hour before bedtime.',
        'Hormonal changes (menstruation, pregnancy, menopause) affect sleep.',
        'A consistent sleep schedule helps regulate your body clock.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: AppTheme.textDark),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Women\'s Health', style: Theme.of(context).textTheme.displaySmall),
                        Text('Know your body, empower yourself',
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                itemCount: _topics.length,
                itemBuilder: (_, i) => _HealthCard(topic: _topics[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthTopic {
  final String icon, title, subtitle;
  final Color color, bg;
  final List<String> content;
  const _HealthTopic({
    required this.icon, required this.title, required this.subtitle,
    required this.color, required this.bg, required this.content,
  });
}

class _HealthCard extends StatefulWidget {
  final _HealthTopic topic;
  const _HealthCard({required this.topic});

  @override
  State<_HealthCard> createState() => _HealthCardState();
}

class _HealthCardState extends State<_HealthCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.topic;
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: AppTheme.cardRadius,
          border: Border.all(color: _expanded ? t.color.withOpacity(0.4) : AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(color: t.bg, borderRadius: BorderRadius.circular(14)),
                  child: Center(child: Text(t.icon, style: const TextStyle(fontSize: 22))),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.title, style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 15)),
                    Text(t.subtitle, style: Theme.of(context).textTheme.bodySmall),
                  ]),
                ),
                Icon(_expanded ? Icons.expand_less : Icons.expand_more,
                    color: AppTheme.textLight),
              ],
            ),
            if (_expanded) ...[
              const SizedBox(height: 14),
              const Divider(color: AppTheme.border),
              const SizedBox(height: 10),
              ...t.content.map((point) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: t.color, fontWeight: FontWeight.w600)),
                    Expanded(child: Text(point,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.55))),
                  ],
                ),
              )).toList(),
              const SizedBox(height: 8),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: t.color),
                  foregroundColor: t.color,
                ),
                onPressed: () => AppHelpers.showSnackBar(
                    context, 'Opening more info about ${t.title}...'),
                child: const Text('Learn more →'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
