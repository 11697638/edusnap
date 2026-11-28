import 'package:flutter/material.dart';
import 'package:edusnap/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

import '../../Models/JournalEntry.dart';
import '../../Utils/DuoLayoutController.dart';
import '../../Utils/app_theme.dart';
import '../../Utils/image_from_path.dart';
import '../Add/AddPage.dart';
import 'DetailPageController.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({
    super.key,
    required this.entry,
    required this.onUpdated,
  });

  final JournalEntry entry;
  final void Function(JournalEntry original, JournalEntry updated) onUpdated;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late final DetailPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = DetailPageController(entry: widget.entry);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openEdit() async {
    final JournalEntry? updated = await Navigator.push<JournalEntry>(
      context,
      MaterialPageRoute<JournalEntry>(
        builder: (BuildContext context) => AddPage(entry: _controller.entry),
      ),
    );
    if (updated == null) return;
    final JournalEntry original = _controller.entry;
    widget.onUpdated(original, updated);
    _controller.apply(updated);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? _) {
        final JournalEntry entry = _controller.entry;
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.detailPage),
            automaticallyImplyLeading:
                !DuoLayoutController.instance.sideRailActive,
            actions: <Widget>[
              TextButton(
                onPressed: _openEdit,
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
                child: Text(l10n.edit),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _EntryPhoto(path: entry.photoPath),
                const SizedBox(height: 16),
                Text(
                  entry.title,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.createdOn(
                    DateFormat('yyyy-MM-dd').format(entry.createdAt),
                  ),
                  style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                Text(
                  entry.note,
                  style: TextStyle(fontSize: 16, color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _openEdit,
                  child: Text(l10n.edit),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.back),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EntryPhoto extends StatelessWidget {
  const _EntryPhoto({required this.path});

  final String? path;

  @override
  Widget build(BuildContext context) {
    if (path == null || path!.isEmpty) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(AppTheme.radius),
        ),
        child: const Icon(Icons.image_outlined, size: 64, color: Colors.grey),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      child: imageFromPath(path!, height: 200, width: double.infinity),
    );
  }
}
