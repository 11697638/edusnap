import 'package:flutter/material.dart';
import 'package:edusnap/l10n/app_localizations.dart';

import '../../Utils/LocaleController.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsPage)),
      body: ListenableBuilder(
        listenable: LocaleController.instance,
        builder: (BuildContext context, Widget? _) {
          final bool isChinese =
              LocaleController.instance.locale.languageCode == 'zh';
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.language,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedButton<bool>(
                  segments: <ButtonSegment<bool>>[
                    ButtonSegment<bool>(
                      value: false,
                      label: Text(l10n.english),
                    ),
                    ButtonSegment<bool>(
                      value: true,
                      label: Text(l10n.chinese),
                    ),
                  ],
                  selected: <bool>{isChinese},
                  onSelectionChanged: (Set<bool> selection) {
                    final bool chinese = selection.first;
                    LocaleController.instance.setLocale(
                      chinese
                          ? LocaleController.chinese
                          : LocaleController.english,
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
