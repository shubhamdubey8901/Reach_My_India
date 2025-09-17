import 'package:flutter/material.dart';

import 'app_colors.dart';

class LabelStyles {
  static TextStyle regularBlackTextStyle({
    double? fontSize,
    FontWeight? fontWeight,
  }) {
    return TextStyle(
      color: RmiColors.blackColor,
      fontSize: fontSize ?? 15.0,
      fontWeight: fontWeight ?? FontWeight.w500,
    );
  }

  static TextStyle regularRedTextStyle({
    double? fontSize,
    FontWeight? fontWeight,
  }) {
    return TextStyle(
      color: Colors.red,
      fontSize: fontSize ?? 15.0,
      fontWeight: fontWeight ?? FontWeight.w500,
    );
  }
}
