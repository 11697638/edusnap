import 'package:flutter/material.dart';
import 'package:edusnap/l10n/app_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../Utils/DuoLayoutController.dart';
import '../../Utils/LocaleController.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String? _version;
  String? _buildNumber;

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final PackageInfo info = await PackageInfo.fromPlatform();
      if (!mounted) return;
      setState(() {
        _version = info.version;
        _buildNumber = info.buildNumber;
      });
    } catch (_) {
      // 读取失败时保持 null，界面显示占位符，不让页面崩。
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsPage),
        automaticallyImplyLeading: !DuoLayoutController.instance.sideRailActive,
      ),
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
                const SizedBox(height: 32),
                Text('${l10n.version}: ${_version ?? '-'}'),
                const SizedBox(height: 8),
                Text('${l10n.buildNumber}: ${_buildNumber ?? '-'}'),
              ],
            ),
          );
        },
      ),
    );
  }
}
