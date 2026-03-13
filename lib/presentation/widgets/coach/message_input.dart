import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../common/app_text_field.dart';

class MessageInput extends HookWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final bool enabled;

  const MessageInput({
    super.key,
    required this.controller,
    required this.onSend,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    useListenable(controller);
    final hasText = controller.text.trim().isNotEmpty;
    return Container(
      padding: EdgeInsets.fromLTRB(
        Responsive.spacing(context, 24),
        Responsive.spacing(context, 16),
        Responsive.spacing(context, 24),
        Responsive.spacing(context, 16),
      ),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: AppTextField(
              controller: controller,
              hintText: enabled
                  ? context.l10n.askMeAnything
                  : context.l10n.loginToSendMessages,
              maxLines: null,
              enabled: enabled,
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 8)),
          GestureDetector(
            onTap: (hasText && enabled) ? onSend : null,
            child: Container(
              width: Responsive.iconSize(context, 40),
              height: Responsive.iconSize(context, 40),
              decoration: BoxDecoration(
                color: (hasText && enabled)
                    ? AppColors.primary
                    : AppColors.border,
                borderRadius: BorderRadius.circular(
                  Responsive.iconSize(context, 20),
                ),
              ),
              child: Icon(
                CustomIcons.send,
                color: Colors.white,
                size: Responsive.iconSize(context, 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
