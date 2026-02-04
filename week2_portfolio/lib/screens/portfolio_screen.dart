import 'package:flutter/material.dart';
import '../widgets/header_section.dart';
import '../models/portfolio_data.dart';

class PortfolioScreen extends StatelessWidget {
  final PortfolioData data;

  const PortfolioScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Professional Portfolio'), elevation: 4),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderSection(name: data.name, title: data.title),
              const SizedBox(height: 32),

              // --- Bio Section ---
              const Text(
                'About Me',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(data.bio),
              const SizedBox(height: 32),

              // --- Skills Section ---
              const Text(
                'Skills',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              for (final skill in data.skills)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Text('• $skill'),
                ),
              const SizedBox(height: 32),

              // --- Education Section ---
              const Text(
                'Education',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              for (final edu in data.education)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        edu.institution,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(edu.degree),
                      Text(edu.year),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
