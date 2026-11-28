// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'EduSnap';

  @override
  String get listPage => 'List';

  @override
  String get addPage => 'Add';

  @override
  String get editPage => 'Edit';

  @override
  String get detailPage => 'Detail';

  @override
  String get settingsPage => 'Settings';

  @override
  String get titleLabel => 'Title';

  @override
  String get noteLabel => 'Note';

  @override
  String get save => 'Save';

  @override
  String get back => 'Back';

  @override
  String get edit => 'Edit';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get titleMissing => 'Title is missing';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get gallery => 'Gallery';

  @override
  String get camera => 'Camera';

  @override
  String get permissionCameraDenied =>
      'Camera permission is denied. Please enable it in Settings.';

  @override
  String get permissionPhotoDenied =>
      'Photo library permission is denied. Please enable it in Settings.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get chinese => '中文';

  @override
  String get version => 'Version';

  @override
  String get buildNumber => 'Build number';

  @override
  String createdOn(String date) {
    return 'Created on $date';
  }
}
