import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class AppTextField extends StatefulWidget {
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
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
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
          color: widget.controller.text.isNotEmpty
              ? AppColors.primary
              : AppColors.border,
          width: 2,
        ),
      ),
      child: TextField(
         onTapOutside: (_) => FocusScope.of(context).unfocus(),
        controller: widget.controller,
        maxLines: widget.maxLines,
        enabled: widget.enabled,
        keyboardType: widget.keyboardType,
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: const TextStyle(color: AppColors.textSecondary),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(Responsive.spacing(context, 16)),
        ),
        style: TextStyle(
          fontSize: Responsive.fontSize(context, 16),
          color: AppColors.textPrimary,
        ),
        onChanged: widget.onChanged,
      ),
    );
  }
}
