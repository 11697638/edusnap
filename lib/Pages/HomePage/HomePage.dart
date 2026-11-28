import 'package:flutter/material.dart';
import 'package:edusnap/l10n/app_localizations.dart';

import '../../Component/JournalCard/JournalCard.dart';
import '../../Models/JournalEntry.dart';
import '../../Utils/DuoLayoutController.dart';
import '../Add/AddPage.dart';
import '../Detail/DetailPage.dart';
import '../Settings/SettingsPage.dart';
import 'HomePageController.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomePageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomePageController();
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openAdd() async {
    final JournalEntry? entry = await Navigator.push<JournalEntry>(
      context,
      MaterialPageRoute<JournalEntry>(
        builder: (BuildContext context) => const AddPage(),
      ),
    );
    if (entry != null) {
      _controller.insertAtTop(entry);
    }
  }

  void _openSettings() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const SettingsPage(),
      ),
    );
  }

  void _openDetail(JournalEntry entry) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => DetailPage(
          entry: entry,
          onUpdated: _controller.replace,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          tooltip: l10n.settingsPage,
          onPressed: _openSettings,
          icon: const Icon(Icons.settings),
        ),
        title: Text(l10n.listPage),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.addPage,
            onPressed: _openAdd,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (BuildContext context, Widget? _) {
          return ListenableBuilder(
            listenable: DuoLayoutController.instance,
            builder: (BuildContext context, Widget? _) {
              final bool fullScreen = DuoLayoutController.instance.fullyOpen;
              return ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                itemCount: _controller.entries.length,
                itemBuilder: (BuildContext context, int index) {
                  final JournalEntry entry = _controller.entries[index];
                  return Dismissible(
                    key: ObjectKey(entry),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: scheme.error,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Icon(Icons.delete, color: scheme.onError),
                    ),
                    onDismissed: (DismissDirection direction) {
                      _controller.remove(entry);
                    },
                    child: JournalCard(
                      entry: entry,
                      fullWidth: fullScreen,
                      onTap: () => _openDetail(entry),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
