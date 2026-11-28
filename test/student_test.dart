import 'package:edusnap/Models/student.dart';
import 'package:edusnap/Controllers/student_controller.dart';
import 'package:flutter_test/flutter_test.dart';

/// 这一层测试不碰 UI，只验证 Model 的规则和 Controller 的状态流转，
/// 这正是 MVC 分层带来的好处：业务逻辑可以脱离界面单独验证。
void main() {
  group('Student (Model)', () {
    test('grade 由 score 推导', () {
      expect(const Student(id: 'a', name: 'A', score: 95).grade, 'A');
      expect(const Student(id: 'b', name: 'B', score: 82).grade, 'B');
      expect(const Student(id: 'c', name: 'C', score: 60).grade, 'D');
      expect(const Student(id: 'd', name: 'D', score: 59).grade, 'E');
    });

    test('isPassed 以 60 为界', () {
      expect(const Student(id: 'a', name: 'A', score: 60).isPassed, isTrue);
      expect(const Student(id: 'b', name: 'B', score: 59).isPassed, isFalse);
    });

    test('copyWith 不改 id', () {
      const s = Student(id: 's01', name: '林小雨', score: 92);
      final next = s.copyWith(score: 96);
      expect(next.id, 's01');
      expect(next.score, 96);
    });
  });

  group('StudentController', () {
    test('load 后进入 ready 并算出平均分', () async {
      final c = StudentController();
      expect(c.status, LoadStatus.idle);
      await c.load();
      expect(c.status, LoadStatus.ready);
      expect(c.students.length, 4);
      expect(c.averageScore, closeTo((92 + 78 + 65 + 51) / 4, 0.001));
      c.dispose();
    });

    test('addScore 把分数钳制在 0~100', () async {
      final c = StudentController();
      await c.load();
      c.addScore('s01', 50);
      expect(c.students.firstWhere((s) => s.id == 's01').score, 100);
      c.addScore('s04', -100);
      expect(c.students.firstWhere((s) => s.id == 's04').score, 0);
      c.dispose();
    });

    test('未知 id 不抛异常', () async {
      final c = StudentController();
      await c.load();
      expect(() => c.addScore('nope', 5), returnsNormally);
      c.dispose();
    });
  });
}
