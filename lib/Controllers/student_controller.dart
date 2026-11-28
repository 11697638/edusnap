import 'package:flutter/foundation.dart';

import '../Models/student.dart';

enum LoadStatus { idle, loading, ready, failed }

/// Controller 层：唯一持有可变业务状态、唯一改写 Model 的地方。
///
/// 规则：
/// 1. 不认识 Widget、不 import material.dart，只依赖 foundation（ChangeNotifier）。
/// 2. 对外只暴露「只读状态」+「意图方法」（load / addScore），页面不能直接改 _students。
/// 3. 状态一变就 notifyListeners()，View 靠监听重绘，不需要自己 setState。
class StudentController extends ChangeNotifier {
  final List<Student> _students = <Student>[];
  LoadStatus _status = LoadStatus.idle;
  String? _error;

  List<Student> get students => List<Student>.unmodifiable(_students);
  LoadStatus get status => _status;
  String? get error => _error;

  double get averageScore {
    if (_students.isEmpty) return 0;
    final total = _students.fold<int>(0, (sum, s) => sum + s.score);
    return total / _students.length;
  }

  int get passedCount => _students.where((s) => s.isPassed).length;

  /// 模拟一次数据读取。真实项目里这里换成 Repository / API 调用，
  /// 但「加载 → 通知 → 页面重绘」的流程不变。
  Future<void> load() async {
    _status = LoadStatus.loading;
    _error = null;
    notifyListeners();

    try {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      _students
        ..clear()
        ..addAll(const <Student>[
          Student(id: 's01', name: '林小雨', score: 92),
          Student(id: 's02', name: '陈子昂', score: 78),
          Student(id: 's03', name: '王一诺', score: 65),
          Student(id: 's04', name: '赵明轩', score: 51),
        ]);
      _status = LoadStatus.ready;
    } catch (e) {
      _error = e.toString();
      _status = LoadStatus.failed;
    }
    notifyListeners();
  }

  /// 改分的唯一入口：页面调用它，而不是自己改 student.score。
  /// 分数被钳制在 0~100，这条业务规则属于 Controller/Model，不属于 UI。
  void addScore(String id, int delta) {
    final index = _students.indexWhere((s) => s.id == id);
    if (index < 0) return;
    final next = (_students[index].score + delta).clamp(0, 100);
    _students[index] = _students[index].copyWith(score: next);
    notifyListeners();
  }
}
