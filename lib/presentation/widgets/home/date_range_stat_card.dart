import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';

class DateRangeStatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color backgroundColor;

  const DateRangeStatCard({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: Responsive.spacing(context, 10),
        horizontal: Responsive.spacing(context, 12),
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 10),
        ),
        border: Border(
          left: BorderSide(color: color, width: 3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.responsiveTextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color.withOpacity(0.8),
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 2)),
          Text(
            value,
            style: context.responsiveTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: color.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }
}
