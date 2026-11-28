import 'package:flutter/material.dart';

import 'image_from_path_io.dart' if (dart.library.html) 'image_from_path_web.dart';

/// 显示一张图片：Web 端用网络图，移动端用文件图。
///
/// 用条件导入让 Web 编译完全不引入 `dart:io`，避免白屏。
Widget imageFromPath(
  String path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
}) {
  return buildImage(path, width: width, height: height, fit: fit);
}
