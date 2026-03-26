import 'package:flutter/material.dart';
import '../views/survey_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khảo Sát',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false, // Ensures UI looks more like standard Material 2 as in mockups
      ),
      home: const SurveyScreen(),
    );
  }
}
