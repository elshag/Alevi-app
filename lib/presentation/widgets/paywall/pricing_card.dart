import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class PricingCard extends StatelessWidget {
  final String title;
  final String price;
  final String period;
  final bool isRecommended;
  final String? savings;
  final VoidCallback onTap;
  final bool isLoading;

  const PricingCard({
    this.isLoading = false,
    super.key,
    required this.title,
    required this.price,
    required this.period,
    required this.isRecommended,
    this.savings,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 20)),
        decoration: BoxDecoration(
          color: isRecommended ? AppColors.primary : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 16),
          ),
          border: Border.all(
            color: isRecommended
                ? AppColors.primary
                : AppColors.border,
            width: isRecommended ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 18),
                          fontWeight: FontWeight.w700,
                          color: isRecommended
                              ? Colors.white
                              : AppColors.textPrimary,
                        ),
                      ),
                      if (savings != null) ...[
                        SizedBox(width: Responsive.spacing(context, 8)),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: Responsive.spacing(context, 8),
                            vertical: Responsive.spacing(context, 4),
                          ),
                          decoration: BoxDecoration(
                            color: isRecommended
                                ? Colors.white.withValues(alpha: 0.2)
                                : AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(
                              Responsive.borderRadius(context, 8),
                            ),
                          ),
                          child: Text(
                            savings!,
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 12),
                              fontWeight: FontWeight.w600,
                              color: isRecommended
                                  ? Colors.white
                                  : AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: Responsive.spacing(context, 4)),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 24),
                          fontWeight: FontWeight.w700,
                          color: isRecommended
                              ? Colors.white
                              : AppColors.textPrimary,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: Responsive.spacing(context, 4),
                        ),
                        child: Text(
                          period,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 14),
                            fontWeight: FontWeight.w500,
                            color: isRecommended
                                ? Colors.white.withValues(alpha: 0.9)
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
            ),
          ),
          isLoading
              ? SizedBox(
                  width: Responsive.iconSize(context, 20),
                  height: Responsive.iconSize(context, 20),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isRecommended ? Colors.white : AppColors.primary,
                    ),
                  ),
                )
              : Icon(
                  Icons.arrow_forward_ios,
                  color: isRecommended
                      ? Colors.white
                      : AppColors.textSecondary,
                  size: Responsive.iconSize(context, 20),
                ),
          ],
        ),
      ),
    );
  }
}

