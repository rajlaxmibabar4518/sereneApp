import 'package:flutter/material.dart';

class GratitudeScreen extends StatefulWidget {
  const GratitudeScreen({super.key});

  @override
  State<GratitudeScreen> createState() => _GratitudeScreenState();
}

class _GratitudeScreenState extends State<GratitudeScreen> {
  final _controller = TextEditingController();

  final List<String> _notes = [];

  void _addNote() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _notes.add(_controller.text);
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gratitude Journal")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Write something you're grateful for...",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _addNote, child: const Text("Add")),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (_, i) => ListTile(
                  leading: const Icon(Icons.favorite),
                  title: Text(_notes[i]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}