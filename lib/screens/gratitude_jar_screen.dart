import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class GratitudeJarScreen extends StatefulWidget {
  const GratitudeJarScreen({super.key});

  @override
  State<GratitudeJarScreen> createState() => _GratitudeJarScreenState();
}

class _GratitudeJarScreenState extends State<GratitudeJarScreen> {
  List<String> notes = [];
  final TextEditingController _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notes = prefs.getStringList('gratitude_notes') ?? [];
    });
  }

  Future<void> _saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('gratitude_notes', notes);
  }

  void _addNote() {
    if (_ctrl.text.isEmpty) return;

    setState(() {
      notes.add(_ctrl.text);
      _ctrl.clear();
    });

    _saveNotes();
  }

  void _showRandom() {
    if (notes.isEmpty) return;

    final note = notes[Random().nextInt(notes.length)];

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("💛 A Happy Memory"),
        content: Text(note),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🫙 Gratitude Jar")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Text("✨💛🌸💙🌿✨", style: TextStyle(fontSize: 24)),

            const SizedBox(height: 10),

            Text("You have ${notes.length} notes in your jar"),

            const SizedBox(height: 10),

            TextField(
              controller: _ctrl,
              decoration: const InputDecoration(
                hintText: "Add something you're grateful for...",
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _addNote,
              child: const Text("+ Add Note"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _showRandom,
              child: const Text("🎲 Read Random Note"),
            ),

            const Divider(),

            Expanded(
              child: ListView.builder(
                itemCount: notes.length,
                itemBuilder: (_, i) => ListTile(
                  leading: const Text("🌸"),
                  title: Text(notes[i]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}