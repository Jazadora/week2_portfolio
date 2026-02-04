import 'package:flutter/material.dart';
import 'screens/portfolio_screen.dart';
import 'models/portfolio_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final portfolioData = PortfolioData(
      name: 'Agboado Jasmine Selasi',
      title: 'BSc Level 300 Information Technology Student',
      bio:
          'Passionate coder who enjoys building cleannd user-friendly applications. Always learning, always improving, and curious about how technology solves real-world problems.',
      skills: ['Web Developing', 'Graphic Design', 'Problem Solving'],
      education: [
        Education(
          institution: 'Valley View University',
          degree: 'BSc Information Technology',
          year: '2024–Present',
        ),
      ],
    );

    return MaterialApp(
      title: 'Professional Portfolio',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PortfolioScreen(data: portfolioData),
    );
  }
}
