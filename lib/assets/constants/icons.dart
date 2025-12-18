import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppIcons {
  static const addPhoto = 'assets/icons/add_photo.svg';
  static const document = 'assets/icons/document.svg';
  static const down = 'assets/icons/down.svg';
}

extension SvgExt on String {
  SvgPicture svg({
    Color? color,
    double? width,
    double? height,
  }) {
    return SvgPicture.asset(
      this,
      colorFilter: color != null ? ColorFilter.mode(color, BlendMode.srcIn) : null,
      width: width,
      height: height,
      fit: BoxFit.cover,
    );
  }
}
