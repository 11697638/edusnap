import 'package:flutter/foundation.dart';

import '../../Models/JournalEntry.dart';

class AddPageController extends ChangeNotifier {
  AddPageController({this.existing});

  final JournalEntry? existing;

  JournalEntry createEntry({
    required String title,
    required String note,
    String? photoPath,
  }) {
    return JournalEntry(
      title: title,
      note: note,
      createdAt: existing?.createdAt ?? DateTime.now(),
      photoPath: photoPath ?? existing?.photoPath,
    );
  }
}
