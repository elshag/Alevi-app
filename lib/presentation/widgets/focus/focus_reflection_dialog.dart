import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class FocusReflectionDialog extends StatefulWidget {
  final String intention;
  final Function(String) onConfirm;

  const FocusReflectionDialog({
    super.key,
    required this.intention,
    required this.onConfirm,
  });

  @override
  State<FocusReflectionDialog> createState() => _FocusReflectionDialogState();
}

class _FocusReflectionDialogState extends State<FocusReflectionDialog> {
  final _textController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(Responsive.spacing(context, 24)),
      child: AppCard(
        padding: EdgeInsets.all(Responsive.spacing(context, 24)),
        borderRadius: Responsive.borderRadius(context, 24),
        backgroundColor: AppColors.background,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Focus Reflection",
              style: context.responsiveTextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 8)),
            Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 12)),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 12)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.flag_outlined,
                    size: Responsive.iconSize(context, 20),
                    color: AppColors.primary,
                  ),
                  SizedBox(width: Responsive.spacing(context, 8)),
                  Expanded(
                    child: Text(
                      widget.intention,
                      style: context.responsiveTextStyle(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 16)),
            Text(
              "Did you achieve it, or was there something that got in the way?",
              style: context.responsiveTextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 24)),
            TextField(
              controller: _textController,
              focusNode: _focusNode,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Share your thoughts...",
                hintStyle: TextStyle(
                  color: AppColors.textSecondary.withOpacity(0.6),
                  fontSize: Responsive.fontSize(context, 14),
                ),
                filled: true,
                fillColor: AppColors.cardBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 12)),
                  borderSide: BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 12)),
                  borderSide: BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 12)),
                  borderSide: BorderSide(color: AppColors.primary, width: 2),
                ),
                contentPadding: EdgeInsets.all(Responsive.spacing(context, 16)),
              ),
              style: context.responsiveTextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  widget.onConfirm(value.trim());
                }
              },
            ),
            SizedBox(height: Responsive.spacing(context, 24)),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    widget.onConfirm("");
                  },
                  child: Text(
                    "Skip",
                    style: context.responsiveTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                SizedBox(width: Responsive.spacing(context, 12)),
                ElevatedButton(
                  onPressed: _textController.text.trim().isEmpty
                      ? null
                      : () => widget.onConfirm(_textController.text.trim()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.spacing(context, 24),
                      vertical: Responsive.spacing(context, 12),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 12)),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Complete",
                    style: context.responsiveTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

