import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:edusnap/l10n/app_localizations.dart';

import 'Pages/HomePage/HomePage.dart';
import 'Utils/LocaleController.dart';
import 'Utils/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocaleController.load();
  runApp(const EduSnapApp());
}

class EduSnapApp extends StatelessWidget {
  const EduSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: LocaleController.instance,
      builder: (BuildContext context, Widget? _) {
        return MaterialApp(
          title: 'EduSnap',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: LocaleController.instance.locale,
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const <Locale>[
            Locale('en'),
            Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
          ],
          home: const HomePage(),
        );
      },
    );
  }
}
