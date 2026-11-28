import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Models/JournalEntry.dart';

class HomePageController extends ChangeNotifier {
  static const String _prefsKey = 'journal_entries';

  final List<JournalEntry> _entries = <JournalEntry>[];
  bool _loaded = false;

  List<JournalEntry> get entries => List<JournalEntry>.unmodifiable(_entries);
  bool get isLoaded => _loaded;

  /// 首次启动时用于演示的种子数据；一旦本地已有保存，就用保存的内容。
  Future<void> load() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? raw = prefs.getString(_prefsKey);
      if (raw != null && raw.isNotEmpty) {
        try {
          final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
          _entries
            ..clear()
            ..addAll(decoded.map((dynamic e) =>
                JournalEntry.fromJson(e as Map<String, dynamic>)));
        } catch (_) {
          // 旧缓存格式不兼容时，回退到种子数据，避免启动崩溃。
          _entries
            ..clear()
            ..addAll(_seed());
        }
      } else {
        _entries
          ..clear()
          ..addAll(_seed());
      }
    } catch (_) {
      // SharedPreferences 不可用（例如极端受限的 Web 环境）也不让 App 崩。
      _entries
        ..clear()
        ..addAll(_seed());
    }
    _loaded = true;
    notifyListeners();
  }

  List<JournalEntry> _seed() => <JournalEntry>[
        JournalEntry(
          title: 'Morning lab notes',
          note:
              'Reviewed photosynthesis slides and marked two quiz questions.',
          createdAt: DateTime(2026, 11, 27, 8, 15),
        ),
        JournalEntry(
          title: 'Parent meeting',
          note: 'Discussed reading progress and agreed on a weekly check-in.',
          createdAt: DateTime(2026, 11, 28, 16, 40),
        ),
        JournalEntry(
          title: 'After-school club',
          note:
              'Science club built a simple circuit. Need extra batteries next week.',
          createdAt: DateTime(2026, 11, 29, 17, 5),
        ),
      ];

  void insertAtTop(JournalEntry entry) {
    _entries.insert(0, entry);
    notifyListeners();
    _save();
  }

  void remove(JournalEntry entry) {
    _entries.remove(entry);
    notifyListeners();
    _save();
  }

  void replace(JournalEntry original, JournalEntry updated) {
    final int index = _entries.indexOf(original);
    if (index < 0) return;
    _entries[index] = updated;
    notifyListeners();
    _save();
  }

  Future<void> _save() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> list =
        _entries.map((JournalEntry e) => e.toJson()).toList();
    await prefs.setString(_prefsKey, jsonEncode(list));
  }
}
