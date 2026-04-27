import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/app_theme.dart';
import '../utils/providers.dart';
import 'gratitude_jar_screen.dart';

// ================= MAIN SCREEN =================
class ReliefScreen extends StatelessWidget {
  const ReliefScreen({super.key});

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
              _header(context),
              const _BreathingWidget(),
              const _AffirmationCard(),
              _sectionLabel(context, 'More tools'),
              const _ToolsGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Stress Relief',
              style: Theme.of(context).textTheme.displaySmall),
          Text(
            'Tools to calm your mind & body',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppTheme.textMid),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: AppTheme.textMid,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ================= BREATHING =================
class _BreathingWidget extends StatefulWidget {
  const _BreathingWidget();

  @override
  State<_BreathingWidget> createState() => _BreathingWidgetState();
}

class _BreathingWidgetState extends State<_BreathingWidget>
    with TickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  Timer? _timer;

  bool _running = false;
  int _count = 0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _scale = Tween(begin: 1.0, end: 1.3).animate(_ctrl);
  }

  void _toggle() {
    if (_running) {
      _timer?.cancel();
      _ctrl.stop();
    } else {
      _ctrl.repeat(reverse: true);
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _count++);
      });
    }
    setState(() => _running = !_running);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        children: [
          const Text('Breathing Exercise'),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: _toggle,
            child: AnimatedBuilder(
              animation: _scale,
              builder: (_, __) => Transform.scale(
                scale: _running ? _scale.value : 1,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.rose, width: 3),
                  ),
                  child: Center(
                    child: Text(
                      _running ? '$_count' : 'Tap',
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _toggle,
            child: Text(_running ? 'Stop' : 'Start Breathing'),
          ),
        ],
      ),
    );
  }
}

// ================= AFFIRMATION =================
class _AffirmationCard extends StatelessWidget {
  const _AffirmationCard();

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<ReliefProvider>();

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 14, 20, 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppTheme.roseGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('Daily Affirmation',
              style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 10),
          Text(
            '"${ReliefProvider.affirmations[prov.affirmationIndex]}"',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () =>
                context.read<ReliefProvider>().nextAffirmation(),
            child: const Text('New affirmation'),
          ),
        ],
      ),
    );
  }
}

// ================= GRID =================
class _ToolsGrid extends StatelessWidget {
  const _ToolsGrid();

  @override
  Widget build(BuildContext context) {
    final tools = [
      _Relief('🧘', 'Meditation', '5-min guided'),
      _Relief('🙏', 'Gratitude', '3 good things'),
      _Relief('🎵', 'Calm Music', 'Relaxing sounds'),
      _Relief('💬', 'Get Support', 'Crisis helplines'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 1.05,
        children: tools.map((t) => _ToolCard(tool: t)).toList(),
      ),
    );
  }
}

class _Relief {
  final String icon, title, desc;
  _Relief(this.icon, this.title, this.desc);
}

// ================= TOOL CARD =================
class _ToolCard extends StatelessWidget {
  final _Relief tool;
  const _ToolCard({required this.tool});

  void _handleTap(BuildContext context) async {
    final title = tool.title;

    if (title == "Meditation") {
      showModalBottomSheet(
        context: context,
        builder: (_) => _MeditationSheet(),
      );
    } else if (title == "Gratitude") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const GratitudeJarScreen(),
        ),
      );
    } else if (title == "Calm Music") {
      final Uri url = Uri.parse("https://open.spotify.com/");
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else if (title == "Get Support") {
      final Uri url = Uri.parse("tel:9152987821");
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _handleTap(context),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tool.icon, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 10),
            Text(tool.title),
            const SizedBox(height: 4),
            Expanded(child: Text(tool.desc)),
          ],
        ),
      ),
    );
  }
}

// ================= MEDITATION =================
class _MeditationSheet extends StatefulWidget {
  @override
  State<_MeditationSheet> createState() => _MeditationSheetState();
}

class _MeditationSheetState extends State<_MeditationSheet> {
  int seconds = 300;
  Timer? timer;

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (seconds > 0) {
        setState(() => seconds--);
      } else {
        timer?.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("🧘 Meditation",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text("Time: $seconds sec"),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: startTimer,
            child: const Text("Start Meditation"),
          ),
        ],
      ),
    );
  }
}