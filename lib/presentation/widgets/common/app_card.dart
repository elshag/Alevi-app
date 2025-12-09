import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? borderRadius;
  final Color? backgroundColor;
  final List<BoxShadow>? boxShadow;
  final EdgeInsets? margin;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.boxShadow,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding ?? EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.background,
        borderRadius: BorderRadius.circular(
          borderRadius ?? Responsive.borderRadius(context, 24),
        ),
        boxShadow:
            boxShadow ??
            [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.08),
                offset: const Offset(0, 4),
                blurRadius: 16,
              ),
            ],
      ),
      child: child,
    );
  }
}
