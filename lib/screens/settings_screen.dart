import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../utils/providers.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;

    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: AppTheme.roseLight,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // 🔥 PROFILE CARD
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppTheme.rose,
                  child: Text(user.initials,
                      style: const TextStyle(color: Colors.white)),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.displayName,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const Text("View & edit profile"),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 🔥 SETTINGS ITEMS

          _tile(context, "👤", "Account & Profile", () {
            _showDialog(context, "Profile Settings",
                "Edit your name, age, and personal details.");
          }),

          _tile(context, "🔔", "Notifications", () {
            context.read<UserProvider>().toggleNotifications();
          }),

          _tile(context, "🔒", "Privacy & Security", () {
            context.read<UserProvider>().toggleBiometric();
          }),

          _tile(context, "🎨", "Appearance", () {
            _showDialog(context, "Theme",
                "Dark mode feature can be added here 🌙");
          }),

          _tile(context, "🧠", "Wellness Preferences", () {
            _showDialog(context, "Wellness Preferences",
                "Customize reminders, meditation & goals.");
          }),

          _tile(context, "📊", "Data & Storage", () {
            _confirmClearData(context);
          }),

          _tile(context, "🌐", "Language & Region", () {
            _showDialog(context, "Language",
                "Language selection feature here 🌐");
          }),

          _tile(context, "💬", "Support & Feedback", () {
            _showDialog(context, "Support",
                "Contact us at support@serene.app");
          }),

          _tile(context, "ℹ️", "About Serene", () {
            showAboutDialog(
              context: context,
              applicationName: "Serene",
              applicationVersion: "1.0.0",
              children: const [
                Text("A wellness app for women 🌸"),
              ],
            );
          }),
        ],
      ),
    );
  }

  // 🔹 TILE
  Widget _tile(BuildContext context, String icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: ListTile(
        leading: Text(icon, style: const TextStyle(fontSize: 20)),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: onTap,
      ),
    );
  }

  // 🔹 SIMPLE DIALOG
  void _showDialog(BuildContext context, String title, String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  // 🔹 CLEAR DATA CONFIRM
  void _confirmClearData(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Clear Data"),
        content: const Text("Are you sure you want to clear app data?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Data cleared (demo)")),
              );
            },
            child: const Text("Clear"),
          ),
        ],
      ),
    );
  }
}