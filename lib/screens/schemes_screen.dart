import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart'; // ✅ NEW

import '../utils/app_theme.dart';
import '../utils/providers.dart';
import '../utils/helpers.dart';
import '../models/scheme.dart';

class SchemesScreen extends StatefulWidget {
  const SchemesScreen({super.key});

  @override
  State<SchemesScreen> createState() => _SchemesScreenState();
}

class _SchemesScreenState extends State<SchemesScreen> {
  String _selectedCategory = 'all';
  String _selectedAgeGroup = 'all';

  static const _categories = [
    {'key': 'all', 'label': 'All', 'icon': '🏛'},
    {'key': 'education', 'label': 'Education', 'icon': '📚'},
    {'key': 'health', 'label': 'Health', 'icon': '🩺'},
    {'key': 'employment', 'label': 'Jobs', 'icon': '💼'},
    {'key': 'savings', 'label': 'Savings', 'icon': '💰'},
    {'key': 'maternity', 'label': 'Maternity', 'icon': '🤰'},
  ];

  List<GovScheme> get _filtered {
    var list = SchemesData.allSchemes;

    if (_selectedCategory != 'all') {
      list = list.where((s) => s.category == _selectedCategory).toList();
    }

    if (_selectedAgeGroup != 'all') {
      list = list
          .where((s) => s.ageGroups.contains(_selectedAgeGroup))
          .toList();
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final userAge = context.watch<UserProvider>().profile.ageGroup;

    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text('Government Schemes'),
        backgroundColor: AppTheme.roseLight,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              "Showing schemes for your age group: $userAge",
              style: const TextStyle(fontSize: 12),
            ),
          ),

          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (_, i) {
                final cat = _categories[i];
                final isActive = _selectedCategory == cat['key'];

                return GestureDetector(
                  onTap: () =>
                      setState(() => _selectedCategory = cat['key']!),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: isActive ? AppTheme.rose : Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        "${cat['icon']} ${cat['label']}",
                        style: TextStyle(
                          color: isActive ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonFormField<String>(
              value: _selectedAgeGroup,
              decoration: const InputDecoration(
                labelText: "Filter by Age Group",
                border: OutlineInputBorder(),
              ),
              items: ['all', '16-20', '21-25', '26-30', '31-35']
                  .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e.toUpperCase()),
              ))
                  .toList(),
              onChanged: (val) {
                setState(() => _selectedAgeGroup = val!);
              },
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: _filtered.isEmpty
                ? const _EmptySchemes()
                : ListView.builder(
              itemCount: _filtered.length,
              itemBuilder: (_, i) =>
                  _SchemeCard(scheme: _filtered[i]),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= SCHEME CARD =================

class _SchemeCard extends StatelessWidget {
  final GovScheme scheme;
  const _SchemeCard({required this.scheme});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("${scheme.icon} ${scheme.name}",
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold)),

          const SizedBox(height: 6),

          Text(scheme.description),

          const SizedBox(height: 6),

          Text("Category: ${scheme.category}"),
          Text("Age: ${scheme.ageRange}"),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () async {
              final url = Uri.parse(scheme.applyLink);

              try {
                if (await canLaunchUrl(url)) {
                  await launchUrl(
                    url,
                    mode: LaunchMode.externalApplication,
                  );
                } else {
                  throw "Cannot open";
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Could not open link")),
                );
              }
            },
            child: const Text("Apply"),
          )
        ],
      ),
    );
  }
}

// ================= EMPTY =================

class _EmptySchemes extends StatelessWidget {
  const _EmptySchemes();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("No schemes found"),
    );
  }
}