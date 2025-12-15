import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class FocusIntentionDialog extends StatefulWidget {
  final Function(String) onConfirm;
  final VoidCallback onCancel;

  const FocusIntentionDialog({
    super.key,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  State<FocusIntentionDialog> createState() => _FocusIntentionDialogState();
}

class _FocusIntentionDialogState extends State<FocusIntentionDialog> {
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
              "Focus Intention",
              style: context.responsiveTextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 8)),
            Text(
              "What do you want to achieve in these 25 minutes?",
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
                hintText: "e.g., Finish writing the introduction, Review 3 chapters, Complete the design mockup...",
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
                  onPressed: widget.onCancel,
                  child: Text(
                    "Cancel",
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
                    "Start Focus",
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

