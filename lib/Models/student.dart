/// Model 层：只描述「数据长什么样」和「数据自己的规则」。
///
/// 规则：
/// 1. 不 import 'package:flutter/material.dart'（Model 不认识 UI）。
/// 2. 不发网络请求、不读 BuildContext（那是 Controller 的事）。
/// 3. 可以放纯计算，例如 grade / isPassed 这种由字段推导出来的东西。
class Student {
  const Student({
    required this.id,
    required this.name,
    required this.score,
  });

  final String id;
  final String name;
  final int score;

  /// 由 score 推导，不单独存字段，避免出现「两个事实」互相打架。
  String get grade {
    if (score >= 90) return 'A';
    if (score >= 80) return 'B';
    if (score >= 70) return 'C';
    if (score >= 60) return 'D';
    return 'E';
  }

  bool get isPassed => score >= 60;

  Student copyWith({String? name, int? score}) => Student(
        id: id,
        name: name ?? this.name,
        score: score ?? this.score,
      );

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json['id'] as String,
        name: json['name'] as String,
        score: (json['score'] as num).toInt(),
      );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'score': score};

  @override
  String toString() => 'Student($id, $name, $score)';
}
