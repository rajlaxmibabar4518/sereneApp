import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/app_theme.dart';
import '../utils/providers.dart';
import '../utils/helpers.dart';
import '../widgets/mood_chart_widget.dart';

import 'schemes_screen.dart';
import 'mood_screen.dart';
import 'journal_screen.dart';
import 'relief_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;
    final mood = context.watch<MoodProvider>();

    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 🔥 HEADER
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${AppHelpers.getGreeting()},",
                          style: TextStyle(color: AppTheme.textLight),
                        ),
                        Text(
                          '${user.displayName} 🌸',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ],
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () =>
                          context.read<AppProvider>().setTab(4),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: AppTheme.rose,
                        child: Text(
                          user.initials,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 🔥 TITLE
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                child: Text(
                  'Your tools',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textMid,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // 🔥 UPDATED GRID (ONLY REQUIRED CARDS)
              _QuickToolsGrid(),

              const SizedBox(height: 16),

              // 🔥 WEEKLY MOOD
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
                child: Text(
                  'This week',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textMid,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: MoodChartWidget(data: mood.chartData),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickToolsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    final tools = [

      // 🧠 MOOD
      _ToolData(
        '🧠',
        'Mood Tracker',
        'Log today\'s emotion',
            () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MoodScreen()),
          );
        },
      ),

      // 📝 JOURNAL
      _ToolData(
        '📝',
        'My Journal',
        'Write your thoughts',
            () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const JournalScreen()),
          );
        },
      ),

      // 🌿 STRESS RELIEF
      _ToolData(
        '🌿',
        'Stress Relief',
        'Breathe & relax',
            () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ReliefScreen()),
          );
        },
      ),

      // 🏛 GOV SCHEMES
      _ToolData(
        '🏛',
        'Gov Schemes',
        'Benefits for you',
            () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SchemesScreen()),
          );
        },
      ),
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
        children: tools.map((t) => _QuickCard(data: t)).toList(),
      ),
    );
  }
}

class _ToolData {
  final String icon, title, subtitle;
  final VoidCallback onTap;

  _ToolData(this.icon, this.title, this.subtitle, this.onTap);
}

class _QuickCard extends StatefulWidget {
  final _ToolData data;
  const _QuickCard({required this.data});

  @override
  State<_QuickCard> createState() => _QuickCardState();
}

class _QuickCardState extends State<_QuickCard>
    with SingleTickerProviderStateMixin {

  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scale = Tween<double>(begin: 1, end: 0.95).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.data.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: AppTheme.cardRadius,
            border: Border.all(color: AppTheme.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.data.icon,
                  style: const TextStyle(fontSize: 28)),

              const SizedBox(height: 10),

              Text(
                widget.data.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge,
              ),

              const SizedBox(height: 4),

              Expanded(
                child: Text(
                  widget.data.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}