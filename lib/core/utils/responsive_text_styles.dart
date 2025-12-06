import 'package:flutter/material.dart';
import 'responsive.dart';

extension ResponsiveTextStyles on BuildContext {
  TextStyle responsiveTextStyle({
    required double fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
  }) {
    return TextStyle(
      fontSize: Responsive.fontSize(this, fontSize),
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }
}
