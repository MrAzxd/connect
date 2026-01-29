import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AiJobPreviewScreen extends StatelessWidget {
  final String jobText;

  const AiJobPreviewScreen({super.key, required this.jobText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Generated Job Post"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "📝 Job Preview",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 16),
              
              // AI Generated Job Post Text
              Text(
                jobText,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 25),

              // Optional: Button to copy job post to clipboard
              Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Copy to clipboard
                    Clipboard.setData(ClipboardData(text: jobText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Job post copied!')),
                    );
                  },
                  icon: const Icon(Icons.copy),
                  label: const Text("Copy Job Post"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
