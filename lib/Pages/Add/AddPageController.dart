import 'package:flutter/foundation.dart';

import '../../Models/JournalEntry.dart';

class AddPageController extends ChangeNotifier {
  AddPageController({this.existing});

  final JournalEntry? existing;

  String get pageName => existing == null ? 'Add' : 'Edit';

  JournalEntry createEntry({required String title, required String note}) {
    return JournalEntry(
      title: title,
      note: note,
      createdAt: existing?.createdAt ?? DateTime.now(),
    );
  }
}
