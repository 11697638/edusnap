import 'package:flutter/foundation.dart';

import '../../Models/JournalEntry.dart';

class HomePageController extends ChangeNotifier {
  String get pageName => 'List';

  final List<JournalEntry> _entries = <JournalEntry>[
    JournalEntry(
      title: 'Morning lab notes',
      note: 'Reviewed photosynthesis slides and marked two quiz questions.',
      createdAt: DateTime(2026, 11, 27, 8, 15),
    ),
    JournalEntry(
      title: 'Parent meeting',
      note: 'Discussed reading progress and agreed on a weekly check-in.',
      createdAt: DateTime(2026, 11, 28, 16, 40),
    ),
    JournalEntry(
      title: 'After-school club',
      note: 'Science club built a simple circuit. Need extra batteries next week.',
      createdAt: DateTime(2026, 11, 29, 17, 5),
    ),
  ];

  List<JournalEntry> get entries => List<JournalEntry>.unmodifiable(_entries);

  void insertAtTop(JournalEntry entry) {
    _entries.insert(0, entry);
    notifyListeners();
  }

  void remove(JournalEntry entry) {
    _entries.remove(entry);
    notifyListeners();
  }

  void replace(JournalEntry original, JournalEntry updated) {
    final int index = _entries.indexOf(original);
    if (index < 0) return;
    _entries[index] = updated;
    notifyListeners();
  }
}
