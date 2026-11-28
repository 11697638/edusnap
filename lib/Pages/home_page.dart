import 'package:flutter/material.dart';

import '../Component/student_card.dart';
import '../Controllers/student_controller.dart';
import '../Utils/app_theme.dart';

/// View 层（页面）：把 Controller 的状态翻译成界面。
///
/// 规则：
/// 1. 页面只读 controller 的状态、只调用 controller 的方法。
/// 2. 用 AnimatedBuilder 监听，不自己复制一份数据到 State 里
///    （复制就会出现「页面显示和真实数据不一致」的经典 bug）。
/// 3. 导航、SnackBar、弹窗这类「跟 UI 有关的事」留在页面里，不要塞进 Controller。
class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.controller});

  final StudentController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EduSnap',
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.4),
        ),
        actions: <Widget>[
          IconButton(
            tooltip: '重新加载',
            onPressed: controller.load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: controller,
        builder: (BuildContext context, Widget? _) {
          switch (controller.status) {
            case LoadStatus.idle:
            case LoadStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case LoadStatus.failed:
              return _ErrorView(
                message: controller.error ?? '未知错误',
                onRetry: controller.load,
              );
            case LoadStatus.ready:
              return _ReadyView(controller: controller);
          }
        },
      ),
    );
  }
}

class _ReadyView extends StatelessWidget {
  const _ReadyView({required this.controller});

  final StudentController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Row(
            children: <Widget>[
              _Stat(label: '学生数', value: '${controller.students.length}'),
              _Stat(
                label: '平均分',
                value: controller.averageScore.toStringAsFixed(1),
              ),
              _Stat(label: '通过', value: '${controller.passedCount}'),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 24),
            itemCount: controller.students.length,
            itemBuilder: (BuildContext context, int index) {
              final student = controller.students[index];
              return StudentCard(
                student: student,
                onAdd: (int delta) => controller.addScore(student.id, delta),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: <Widget>[
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.ink,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppTheme.muted),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(Icons.cloud_off, size: 40, color: AppTheme.muted),
          const SizedBox(height: 12),
          Text(message, style: const TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 12),
          FilledButton(onPressed: onRetry, child: const Text('重试')),
        ],
      ),
    );
  }
}
