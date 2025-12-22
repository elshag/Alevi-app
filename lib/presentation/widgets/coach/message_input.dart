import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../common/app_text_field.dart';

class MessageInput extends StatefulWidget {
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
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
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
    final hasText = widget.controller.text.trim().isNotEmpty;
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
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: AppTextField(
                controller: widget.controller,
                hintText: widget.enabled
                    ? context.l10n.askMeAnything
                    : context.l10n.loginToSendMessages,
                maxLines: null,
                enabled: widget.enabled,
                onChanged: (_) => setState(() {}),
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 8)),
            GestureDetector(
              onTap: (hasText && widget.enabled) ? widget.onSend : null,
              child: Container(
                width: Responsive.iconSize(context, 40),
                height: Responsive.iconSize(context, 40),
                decoration: BoxDecoration(
                  color: (hasText && widget.enabled)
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
      ),
    );
  }
}
