import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/app_theme.dart';
import '../utils/providers.dart';

import 'dashboard_screen.dart';
import 'mood_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  // ✅ ONLY 3 SCREENS
  static final List<Widget> _screens = [
    const DashboardScreen(), // 0 → Home
    const MoodScreen(),      // 1 → Mood
    const ProfileScreen(),   // 2 → Profile
  ];

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();

    return Scaffold(
      body: IndexedStack(
        index: app.currentTab,
        children: _screens,
      ),
      bottomNavigationBar: _SereneNavBar(
        currentIndex: app.currentTab,
      ),
    );
  }
}

class _SereneNavBar extends StatelessWidget {
  final int currentIndex;
  const _SereneNavBar({required this.currentIndex});

  // ✅ ONLY 3 NAV ITEMS
  static const _items = [
    _NavItem(icon: '🏠', label: 'Home'),
    _NavItem(icon: '🧠', label: 'Mood'),
    _NavItem(icon: '👤', label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.border),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadow,
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: List.generate(_items.length, (i) {
              final isActive = i == currentIndex;

              return Expanded(
                child: GestureDetector(
                  onTap: () =>
                      context.read<AppProvider>().setTab(i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedScale(
                        scale: isActive ? 1.15 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          _items[i].icon,
                          style: const TextStyle(fontSize: 22),
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: isActive
                              ? FontWeight.w500
                              : FontWeight.w400,
                          color: isActive
                              ? AppTheme.rose
                              : AppTheme.textLight,
                        ),
                        child: Text(_items[i].label),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final String icon;
  final String label;

  const _NavItem({
    required this.icon,
    required this.label,
  });
}