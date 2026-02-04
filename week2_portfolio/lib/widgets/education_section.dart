import 'package:flutter/material.dart';
import '../models/portfolio_data.dart';

class EducationSection extends StatelessWidget {
  final List<Education> education;

  const EducationSection({super.key, required this.education});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Education',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...education.map(
          (edu) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.school),
            title: Text(
              edu.institution,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${edu.degree}\n${edu.year}'),
            isThreeLine: true,
          ),
        ),
      ],
    );
  }
}
