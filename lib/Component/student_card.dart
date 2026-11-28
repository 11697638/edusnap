import 'package:flutter/material.dart';

import '../Models/student.dart';
import '../Utils/app_theme.dart';

/// View 层（可复用组件）：只接收数据 + 回调，自己绝不改数据。
///
/// 规则：无业务逻辑、无 Future、无网络。给它什么就画什么，
/// 想改数据就通过 onAdd 把意图抛回给上层 Controller。
class StudentCard extends StatelessWidget {
  const StudentCard({
    super.key,
    required this.student,
    required this.onAdd,
  });

  final Student student;
  final void Function(int delta) onAdd;

  @override
  Widget build(BuildContext context) {
    final accent = student.isPassed ? AppTheme.pass : AppTheme.fail;
    return Card(
      elevation: 0,
      color: AppTheme.surface,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius),
        side: const BorderSide(color: AppTheme.border),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 20,
              backgroundColor: accent.withValues(alpha: 0.15),
              child: Text(
                student.grade,
                style: TextStyle(
                  color: accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    student.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${student.id} · ${student.score} 分 · ${student.isPassed ? '已通过' : '未通过'}',
                    style: const TextStyle(fontSize: 12.5, color: AppTheme.muted),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: '减 5 分',
              onPressed: () => onAdd(-5),
              icon: const Icon(Icons.remove_circle_outline, color: AppTheme.muted),
            ),
            IconButton(
              tooltip: '加 5 分',
              onPressed: () => onAdd(5),
              icon: const Icon(Icons.add_circle_outline, color: AppTheme.accent),
            ),
          ],
        ),
      ),
    );
  }
}
