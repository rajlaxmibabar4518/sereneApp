import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../utils/app_theme.dart';
import '../utils/providers.dart';
import '../utils/auth_service.dart';

import 'splash_screen.dart';
import 'settings_screen.dart'; // ✅ NEW

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final profile = userProvider.profile;

    final firebaseUser = FirebaseAuth.instance.currentUser;

    final displayName =
        firebaseUser?.displayName ?? profile.displayName;

    final email = firebaseUser?.email ?? "Anonymous User";

    final photoUrl = firebaseUser?.photoURL;

    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: AppTheme.roseLight,
        elevation: 0,
        actions: [
          // 🔥 SETTINGS ICON
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // 🔥 PROFILE IMAGE
            CircleAvatar(
              radius: 42,
              backgroundColor: AppTheme.rose,
              backgroundImage:
              photoUrl != null ? NetworkImage(photoUrl) : null,
              child: photoUrl == null
                  ? Text(
                profile.initials,
                style: const TextStyle(
                    fontSize: 24, color: Colors.white),
              )
                  : null,
            ),

            const SizedBox(height: 12),

            // 🔥 NAME
            Text(
              displayName,
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: 6),

            // 🔥 EMAIL
            Text(
              email,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: AppTheme.textMid),
            ),

            const SizedBox(height: 20),

            // 🔒 SETTINGS TOGGLES
            _ToggleSetting(
              icon: '🔒',
              iconBg: AppTheme.roseLight,
              title: 'Biometric lock',
              subtitle: 'Fingerprint / Face ID',
              value: profile.biometricEnabled,
              onChanged: (_) =>
                  context.read<UserProvider>().toggleBiometric(),
            ),

            _ToggleSetting(
              icon: '🔔',
              iconBg: AppTheme.sageLight,
              title: 'Notifications',
              subtitle: 'Daily reminders',
              value: profile.notificationsEnabled,
              onChanged: (_) =>
                  context.read<UserProvider>().toggleNotifications(),
            ),

            const SizedBox(height: 20),

            // 🔥 OPEN SETTINGS BUTTON
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SettingsScreen()),
                  );
                },
                icon: const Icon(Icons.settings),
                label: const Text("Open Settings"),
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 LOGOUT BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                ),
                onPressed: () async {
                  await AuthService.logout();

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SplashScreen()),
                        (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text("Logout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= TOGGLE =================
class _ToggleSetting extends StatelessWidget {
  final String icon, title, subtitle;
  final Color iconBg;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleSetting({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(icon, style: const TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: Theme.of(context).textTheme.labelLarge),
                Text(subtitle,
                    style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppTheme.rose,
          ),
        ],
      ),
    );
  }
}