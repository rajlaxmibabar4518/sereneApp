import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class CareerScreen extends StatelessWidget {
  const CareerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: AppTheme.cream,
        appBar: AppBar(
          title: const Text("Career Help 📚"),
          backgroundColor: AppTheme.roseLight,
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: "Courses"),
              Tab(text: "Resume"),
              Tab(text: "Interview"),
              Tab(text: "Women"),
              Tab(text: "Roadmap"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _CoursesTab(),
            _ResumeTab(),
            _InterviewTab(),
            _WomenTab(),
            _RoadmapTab(),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// 📚 COURSES TAB
//////////////////////////////////////////////////

class _CoursesTab extends StatelessWidget {
  const _CoursesTab();

  @override
  Widget build(BuildContext context) {
    final courses = [
      "Python for Beginners — Google (6 weeks)",
      "Data Analytics — Google (3 months)",
      "UI/UX Design — Coursera (4 weeks)",
      "Digital Marketing — Meta (5 weeks)",
      "Financial Literacy — NSE (2 weeks)",
      "English Communication — British Council",
      "Canva Design — 1 week",
      "Mental Health First Aid — WHO",
      "PM e-Vidya — SWAYAM",
      "Web Development — freeCodeCamp",
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: courses.length,
      itemBuilder: (_, i) => _card(courses[i]),
    );
  }
}

//////////////////////////////////////////////////
// 📄 RESUME TAB
//////////////////////////////////////////////////

class _ResumeTab extends StatelessWidget {
  const _ResumeTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _section("Resume Structure", [
          "Personal details",
          "Professional summary",
          "Work experience (STAR)",
          "Education",
          "Skills",
          "Projects",
          "Certifications",
        ]),
        _section("Common Mistakes", [
          "Using 'responsible for'",
          "Generic objectives",
          "Too long resume",
          "No achievements",
        ]),
        _section("Action Verbs", [
          "Led, Built, Designed, Managed",
          "Increased, Reduced, Created",
        ]),
        _section("ATS Tips", [
          "Use standard headings",
          "No tables/images",
          "Match job keywords",
        ]),
      ],
    );
  }
}

//////////////////////////////////////////////////
// 🎤 INTERVIEW TAB
//////////////////////////////////////////////////

class _InterviewTab extends StatelessWidget {
  const _InterviewTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _section("HR Questions", [
          "Tell me about yourself",
          "Why this company?",
          "Strengths & weaknesses",
          "Why should we hire you?",
        ]),
        _section("STAR Method", [
          "Situation → Task → Action → Result",
        ]),
        _section("Body Language", [
          "Eye contact",
          "Smile",
          "No crossed arms",
        ]),
        _section("Ask Interviewer", [
          "Team culture?",
          "Growth opportunities?",
        ]),
      ],
    );
  }
}

//////////////////////////////////////////////////
// 💼 WOMEN TAB
//////////////////////////////////////////////////

class _WomenTab extends StatelessWidget {
  const _WomenTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _section("Government Portals", [
          "NCS Portal",
          "UPSC / SSC",
          "Railways",
          "Bank Exams",
        ]),
        _section("Entrepreneur Support", [
          "MUDRA Loan",
          "Stand-Up India",
          "WEP (NITI Aayog)",
        ]),
        _section("Work From Home", [
          "Fiverr, Upwork",
          "Content Writing",
          "Online Tutoring",
        ]),
      ],
    );
  }
}

//////////////////////////////////////////////////
// 🧾 ROADMAP TAB
//////////////////////////////////////////////////

class _RoadmapTab extends StatelessWidget {
  const _RoadmapTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _section("Age 16–20", [
          "Learn basics",
          "Take certification",
          "Build project",
        ]),
        _section("Age 21–25", [
          "Choose career",
          "Apply jobs",
          "Network",
        ]),
        _section("Age 26–30", [
          "Upskill",
          "Promotion",
          "LinkedIn growth",
        ]),
        _section("Age 31–35", [
          "Returnship",
          "Freelance",
          "Re-entry programs",
        ]),
      ],
    );
  }
}

//////////////////////////////////////////////////
// 🔹 COMMON UI
//////////////////////////////////////////////////

Widget _section(String title, List<String> items) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title,
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      ...items.map((e) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text("• $e"),
      )),
      const SizedBox(height: 16),
    ],
  );
}

Widget _card(String text) {
  return Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Text(text),
    ),
  );
}