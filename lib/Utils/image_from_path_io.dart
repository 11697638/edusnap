import 'dart:io';

import 'package:flutter/material.dart';

/// 移动端实现：用本地文件路径显示图片。
Widget buildImage(
  String path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
}) {
  return Image.file(
    File(path),
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (_, _, _) => const Icon(Icons.broken_image, color: Colors.grey),
  );
}
