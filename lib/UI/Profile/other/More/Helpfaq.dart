import 'package:flutter/material.dart';

class HelpFaqPage extends StatelessWidget {
  const HelpFaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Help & FAQ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF121212),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          FaqItem(
            question: "How do I search for a movie?",
            answer:
                "Use the search bar on the home screen. You can search by title, genre, or actor.",
          ),
          FaqItem(
            question: "Can I watch movies inside the app?",
            answer:
                "Currently, MovieMate provides trailers and info. Streaming support may come in future updates.",
          ),
          FaqItem(
            question: "Is the app available in Khmer?",
            answer:
                "Yes! You can switch languages in the settings to enjoy Khmer-friendly labels and content.",
          ),
          FaqItem(
            question: "How do I report a bug or suggest a feature?",
            answer:
                "Go to the Contact section in the About Page or email us at support@moviemate.app.",
          ),
          FaqItem(
            question: "Does the app work offline?",
            answer:
                "You need an internet connection to browse and search movies. Offline mode is not supported yet.",
          ),
        ],
      ),
    );
  }
}

class FaqItem extends StatefulWidget {
  final String question;
  final String answer;

  const FaqItem({required this.question, required this.answer, super.key});

  @override
  State<FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<FaqItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[850],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        title: Text(
          widget.question,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              widget.answer,
              style: const TextStyle(color: Colors.white70),
            ),
          ),
        ],
        onExpansionChanged: (expanded) => setState(() => _expanded = expanded),
        trailing: Icon(
          _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
          color: Colors.white,
        ),
      ),
    );
  }
}
