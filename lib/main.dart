import 'package:flutter/material.dart';

import 'Pages/HomePage/HomePage.dart';
import 'Utils/app_theme.dart';

void main() {
  runApp(const EduSnapApp());
}

class EduSnapApp extends StatelessWidget {
  const EduSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduSnap',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomePage(),
    );
  }
}
