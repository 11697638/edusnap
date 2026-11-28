// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'EduSnap';

  @override
  String get listPage => '列表';

  @override
  String get addPage => '新增';

  @override
  String get editPage => '编辑';

  @override
  String get detailPage => '详情';

  @override
  String get settingsPage => '设置';

  @override
  String get titleLabel => '标题';

  @override
  String get noteLabel => '笔记';

  @override
  String get save => '保存';

  @override
  String get back => '返回';

  @override
  String get edit => '编辑';

  @override
  String get cancel => '取消';

  @override
  String get ok => '确定';

  @override
  String get titleMissing => '缺少标题';

  @override
  String get addPhoto => '添加照片';

  @override
  String get changePhoto => '更换照片';

  @override
  String get gallery => '相册';

  @override
  String get camera => '相机';

  @override
  String get permissionCameraDenied => '相机权限被拒绝，请在设置中开启。';

  @override
  String get permissionPhotoDenied => '相册权限被拒绝，请在设置中开启。';

  @override
  String get openSettings => '打开设置';

  @override
  String get language => '语言';

  @override
  String get english => 'English';

  @override
  String get chinese => '中文';

  @override
  String get version => '版本';

  @override
  String get buildNumber => '构建号';

  @override
  String createdOn(String date) {
    return '$date 创建';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'EduSnap';

  @override
  String get listPage => '清單';

  @override
  String get addPage => '新增';

  @override
  String get editPage => '編輯';

  @override
  String get detailPage => '詳情';

  @override
  String get settingsPage => '設定';

  @override
  String get titleLabel => '標題';

  @override
  String get noteLabel => '筆記';

  @override
  String get save => '儲存';

  @override
  String get back => '返回';

  @override
  String get edit => '編輯';

  @override
  String get cancel => '取消';

  @override
  String get ok => '確定';

  @override
  String get titleMissing => '缺少標題';

  @override
  String get addPhoto => '新增照片';

  @override
  String get changePhoto => '更換照片';

  @override
  String get gallery => '相簿';

  @override
  String get camera => '相機';

  @override
  String get permissionCameraDenied => '相機權限已被拒絕，請在設定中開啟。';

  @override
  String get permissionPhotoDenied => '相簿權限已被拒絕，請在設定中開啟。';

  @override
  String get openSettings => '開啟設定';

  @override
  String get language => '語言';

  @override
  String get english => 'English';

  @override
  String get chinese => '中文';

  @override
  String get version => '版本';

  @override
  String get buildNumber => '建置編號';

  @override
  String createdOn(String date) {
    return '$date 建立';
  }
}
