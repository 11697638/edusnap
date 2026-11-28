import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:itchi_flutter_duo_layout/itchi_flutter_duo_layout.dart';

/// 管理 iPhone Duo 折叠状态与原生侧边栏返回（Session 4）。
///
/// 插件只在 iOS 上提供原生行为，其它平台（含 Web）由插件自身返回
/// `unsupportedPlatform` / unavailable。这里再加一层 `kIsWeb` 守卫与 try-catch，
/// 确保在 Windows 上 `flutter run -d web-server` 能正常编译、不会白屏。
class DuoLayoutController extends ChangeNotifier {
  DuoLayoutController() {
    if (!kIsWeb) {
      _init();
    }
  }

  static DuoLayoutController? _instance;
  static DuoLayoutController get instance =>
      _instance ??= DuoLayoutController();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  DuoFoldSnapshot? _snapshot;
  bool _sideRailActive = false;

  DuoFoldSnapshot? get snapshot => _snapshot;

  /// 原生侧边栏是否激活（折叠设备可用）。激活时用原生返回、隐藏 Flutter 返回。
  bool get sideRailActive => _sideRailActive;

  /// 是否完全展开（跨双屏）：此时应使用全屏/双栏布局。
  bool get fullyOpen => _snapshot?.wantsTwoPanes ?? false;

  StreamSubscription<DuoFoldSnapshot>? _foldSub;
  StreamSubscription<void>? _backSub;

  void _init() {
    try {
      _foldSub = ItchiDuoFold.snapshots.listen(_onSnapshot);
      _backSub = ItchiDuoSideBack.onBack.listen((_) => _onNativeBack());
    } catch (_) {
      // 插件不可用：保持单栏布局。
    }
  }

  void _onSnapshot(DuoFoldSnapshot snap) {
    final bool active = snap.isAvailable;
    final bool changed = active != _sideRailActive;
    _snapshot = snap;
    _sideRailActive = active;
    if (changed) {
      _syncSideBack(active);
    }
    notifyListeners();
  }

  Future<void> _syncSideBack(bool active) async {
    try {
      await ItchiDuoSideBack.setVisible(active);
    } catch (_) {
      // 平台不支持时忽略。
    }
  }

  void _onNativeBack() {
    final NavigatorState? nav = navigatorKey.currentState;
    if (nav != null && nav.canPop()) {
      nav.maybePop();
    }
  }

  @override
  void dispose() {
    _foldSub?.cancel();
    _backSub?.cancel();
    super.dispose();
  }
}
