import 'package:flutter/material.dart';

import '../../Models/JournalEntry.dart';
import '../../Utils/app_theme.dart';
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? _) {
        final JournalEntry entry = _controller.entry;
        return Scaffold(
          appBar: AppBar(
            title: Text(_controller.pageName),
            actions: <Widget>[
              TextButton(
                onPressed: _openEdit,
                child: const Text('Edit'),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  entry.title,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.ink,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  entry.note,
                  style: const TextStyle(fontSize: 16, color: AppTheme.muted),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _openEdit,
                  child: const Text('Edit'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Back'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
