import 'package:flutter/material.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            "App Features",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.lightBlue[300],
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chatbot Feature
              _FeatureCard(
                featureName: "Chatbot",
                description:
                    "Our AI-powered chatbot provides instant responses for health-related queries and appointment bookings.",
                steps: [
                  "Start by typing your query.",
                  "Receive instant health advice or consult a doctor."
                ],
              ),
              const SizedBox(height: 20),

              // Doctors by Category
              _FeatureCard(
                featureName: "Doctors by Category",
                description:
                    "Browse a list of doctors categorized by specialty, such as dentists, surgeons, and more.",
                steps: [
                  "Select a category from the list.",
                  "Choose a doctor from the available options."
                ],
              ),
              const SizedBox(height: 20),

              // Disease Info
              _FeatureCard(
                featureName: "Disease Info",
                description:
                    "Get detailed information about various diseases, symptoms, and treatment options.",
                steps: [
                  "Browse the disease information section.",
                  "Learn about prevention, symptoms, and medications."
                ],
              ),
              const SizedBox(height: 20),

              // Health Blogs
              _FeatureCard(
                featureName: "Health Blogs",
                description:
                    "Read articles and blogs written by health experts on the latest health trends and concerns.",
                steps: [
                  "Select a health blog topic.",
                  "Read informative articles to stay up-to-date."
                ],
              ),
              const SizedBox(height: 20),

              // Hospitals
              _FeatureCard(
                featureName: "Hospitals",
                description:
                    "Find hospitals in your area, categorized by type and facilities.",
                steps: [
                  "Search for hospitals in your region.",
                  "Select a hospital to view more details."
                ],
              ),
              const SizedBox(height: 20),

              // Doctors Listing
              _FeatureCard(
                featureName: "Doctors Listing",
                description:
                    "Browse a complete list of doctors available for consultations.",
                steps: [
                  "Select a doctor based on your health needs.",
                  "Book an appointment directly with the doctor."
                ],
              ),
            ],
          ),
        ));
  }
}

// Feature Card Widget
class _FeatureCard extends StatelessWidget {
  final String featureName;
  final String description;
  final List<String> steps;

  const _FeatureCard({
    required this.featureName,
    required this.description,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              featureName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            const Text(
              "Steps to use:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            for (var step in steps)
              Text(
                "• $step",
                style: const TextStyle(fontSize: 14),
              ),
          ],
        ),
      ),
    );
  }
}
