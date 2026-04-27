import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/app_theme.dart';
import '../utils/providers.dart';
import '../utils/helpers.dart';
import '../models/journal_entry.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  bool _showWrite = false;
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<JournalProvider>();

    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            if (_showWrite) _buildWriteBox(prov),
            Expanded(
              child: prov.allEntries.isEmpty && !_showWrite
                  ? _EmptyJournal(onWrite: () => setState(() => _showWrite = true))
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                itemCount: prov.allEntries.length,
                itemBuilder: (_, i) =>
                    _JournalCard(entry: prov.allEntries[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('My Journal',
                  style: Theme.of(context).textTheme.displaySmall),
              Text('Your private safe space 🔒',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppTheme.textMid)),
            ],
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => setState(() => _showWrite = !_showWrite),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.rose,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWriteBox(JournalProvider prov) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SentimentBadge(sentiment: prov.currentSentiment),
          const SizedBox(height: 10),
          TextField(
            controller: _ctrl,
            maxLines: 5,
            onChanged: (v) => prov.analyzeSentiment(v),
            decoration: const InputDecoration(
              hintText: 'How are you feeling today?',
              border: InputBorder.none,
            ),
          ),
          const Divider(),
          Row(
            children: [
              _btn('💾', 'Save', () async {
                final text = _ctrl.text.trim();
                if (text.isEmpty) return;

                final moodEmoji =
                    context.read<MoodProvider>().selectedEmoji;

                await prov.saveEntry(text, moodEmoji: moodEmoji);

                _ctrl.clear();
                setState(() => _showWrite = false);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Saved')),
                  );
                }
              }),
              const Spacer(),
              _btn('✕', 'Close', () {
                _ctrl.clear();
                setState(() => _showWrite = false);
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _btn(String icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Text(icon),
            const SizedBox(width: 4),
            Text(label),
          ],
        ),
      ),
    );
  }
}

// ================= JOURNAL CARD =================
class _JournalCard extends StatelessWidget {
  final JournalEntry entry;

  const _JournalCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () => _confirmDelete(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: AppTheme.cardRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(entry.preview),
            const SizedBox(height: 6),
            Text(AppHelpers.formatDate(entry.date),
                style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete entry?'),
        content: const Text('This cannot be undone'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              context.read<JournalProvider>().deleteEntry(entry.id);
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Deleted')),
              );
            },
            child: const Text('Delete',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

// ================= SENTIMENT BADGE =================
class _SentimentBadge extends StatelessWidget {
  final String sentiment;

  const _SentimentBadge({required this.sentiment});

  @override
  Widget build(BuildContext context) {
    Color bg;
    String text;

    switch (sentiment) {
      case 'positive':
        bg = Colors.green.shade100;
        text = "✨ Positive mood";
        break;
      case 'negative':
        bg = Colors.red.shade100;
        text = "💙 Feeling low";
        break;
      default:
        bg = Colors.grey.shade200;
        text = "🌸 Neutral mood";
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }
}

// ================= EMPTY STATE =================
class _EmptyJournal extends StatelessWidget {
  final VoidCallback onWrite;

  const _EmptyJournal({required this.onWrite});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: onWrite,
        child: const Text('Start Writing ✨'),
      ),
    );
  }
}