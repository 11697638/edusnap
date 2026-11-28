import 'package:flutter/material.dart';

/// Web 实现：用 URL 显示图片（image_picker 在 Web 上返回的是 blob/网络地址）。
Widget buildImage(
  String path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
}) {
  return Image.network(
    path,
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (_, _, _) => const Icon(Icons.broken_image, color: Colors.grey),
  );
}
