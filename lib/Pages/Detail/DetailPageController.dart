import 'package:flutter/foundation.dart';

import '../../Models/JournalEntry.dart';

class DetailPageController extends ChangeNotifier {
  DetailPageController({required JournalEntry entry}) : _entry = entry;

  JournalEntry _entry;

  JournalEntry get entry => _entry;

  void apply(JournalEntry updated) {
    _entry = updated;
    notifyListeners();
  }
}
