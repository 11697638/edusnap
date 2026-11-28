import 'package:flutter/material.dart';

import 'Controllers/student_controller.dart';
import 'Pages/home_page.dart';
import 'Utils/app_theme.dart';

void main() {
  runApp(const EduSnapApp());
}

/// 根组件：负责「生命周期」——创建 Controller、在销毁时释放它。
/// Controller 放在 State 里而不是 build 里，保证热重载/重建时不会被反复 new 出来。
class EduSnapApp extends StatefulWidget {
  const EduSnapApp({super.key});

  @override
  State<EduSnapApp> createState() => _EduSnapAppState();
}

class _EduSnapAppState extends State<EduSnapApp> {
  late final StudentController _controller;

  @override
  void initState() {
    super.initState();
    _controller = StudentController()..load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduSnap',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: HomePage(controller: _controller),
    );
  }
}
