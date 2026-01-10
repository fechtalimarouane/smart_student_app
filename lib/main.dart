import 'package:flutter/material.dart';
import 'package:smart_student_app/pages/home_page.dart';
import 'package:smart_student_app/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Student Assistant',
      theme: AppTheme.darkTheme,
      home: const HomePage(),
    );
  }
}

