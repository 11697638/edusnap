import 'dart:convert';

import 'package:flutter/material.dart';

import 'image_from_path_io.dart' if (dart.library.html) 'image_from_path_web.dart';

/// 显示一张图片。
///
/// - `data:image...;base64,...`（Web 端持久化的 base64）用 `Image.memory` 显示；
/// - 其余：Web 端用 `Image.network`，移动端用 `Image.file`（条件导入，Web 不引入 dart:io）。
Widget imageFromPath(
  String path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
}) {
  if (path.startsWith('data:image')) {
    final int comma = path.indexOf(',');
    final String base64 = comma >= 0 ? path.substring(comma + 1) : path;
    try {
      return Image.memory(
        base64Decode(base64),
        width: width,
        height: height,
        fit: fit,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) =>
            const Icon(Icons.broken_image, color: Colors.grey),
      );
    } catch (_) {
      // base64 损坏或旧数据不兼容时，降级为灰色占位图标。
      return const Icon(Icons.broken_image, color: Colors.grey);
    }
  }
  return buildImage(path, width: width, height: height, fit: fit);
}
