import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_theme.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final double? fontSize;

  const SectionTitle({super.key, required this.title, this.fontSize});

  @override
  Widget build(BuildContext context) {
    final isTablet = Responsive.isTablet(context);
    final style = fontSize != null
        ? context.appTheme.title3.copyWith(fontSize: fontSize)
        : (isTablet ? context.appTheme.title2 : context.appTheme.title3);
    return Text(title, style: style);
  }
}
