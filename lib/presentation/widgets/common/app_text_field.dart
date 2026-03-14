import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class AppTextField extends HookWidget {
  final TextEditingController controller;
  final String? hintText;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.maxLines,
    this.onChanged,
    this.enabled = true,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    useListenable(controller);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 16),
        vertical: Responsive.spacing(context, 8),
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 16),
        ),
        border: Border.all(
          color: controller.text.isNotEmpty
              ? AppColors.primary.withOpacity(0.2)
              : AppColors.border,
          width: 2,
        ),
      ),
      child: TextField(
        onTapOutside: (_) => FocusScope.of(context).unfocus(),
        controller: controller,
        maxLines: maxLines,
        enabled: enabled,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: context.appTheme.body3.copyWith(
            color: AppColors.textSecondary,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(Responsive.spacing(context, 16)),
        ),
        style: context.appTheme.body3.copyWith(color: AppColors.textPrimary),
        onChanged: onChanged,
      ),
    );
  }
}
