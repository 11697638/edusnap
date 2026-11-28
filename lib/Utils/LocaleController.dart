import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 全局语言控制器：保存/读取用户选择的语言，切换后立即通知界面重建。
class LocaleController extends ChangeNotifier {
  LocaleController._(this._locale);

  static LocaleController? _instance;

  /// 在 main() 里 load() 之后才可用。
  static LocaleController get instance => _instance!;

  static const Locale english = Locale('en');
  static const Locale chinese =
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');

  static const String _prefsKey = 'app_locale';

  Locale _locale;
  Locale get locale => _locale;

  static Future<LocaleController> load() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? code = prefs.getString(_prefsKey);
    _instance = LocaleController._(code == 'zh_Hant' ? chinese : english);
    return _instance!;
  }

  Future<void> setLocale(Locale locale) async {
    if (locale == _locale) return;
    _locale = locale;
    notifyListeners();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, locale == chinese ? 'zh_Hant' : 'en');
  }
}
