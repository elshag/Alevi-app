import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';

class FocusReflectionTextField extends HookWidget {
  const FocusReflectionTextField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final hasFocus = useValueNotifier(focusNode.hasFocus);

    useEffect(() {
      void listener() {
        hasFocus.value = focusNode.hasFocus;
      }

      focusNode.addListener(listener);
      return () => focusNode.removeListener(listener);
    }, [focusNode]);

    return ValueListenableBuilder<bool>(
      valueListenable: hasFocus,
      builder: (context, isFocused, _) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 20),
            ),
            boxShadow: isFocused
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.15),
                      offset: const Offset(0, 4),
                      blurRadius: 16,
                    ),
                  ]
                : null,
          ),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: 8,
            textInputAction: TextInputAction.newline,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: context.l10n.shareYourThoughts,
              hintStyle: TextStyle(
                color: AppColors.textSecondary.withOpacity(0.6),
                fontSize: Responsive.fontSize(context, 16),
              ),
              filled: true,
              fillColor: AppColors.cardBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 20),
                ),
                borderSide: BorderSide(
                  color: isFocused ? AppColors.primary : AppColors.border,
                  width: isFocused ? 2 : 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 20),
                ),
                borderSide: BorderSide(color: AppColors.border, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 20),
                ),
                borderSide: BorderSide(color: AppColors.primary, width: 2),
              ),
              contentPadding: EdgeInsets.all(Responsive.spacing(context, 20)),
            ),
            style: context.responsiveTextStyle(
              fontSize: 16,
              color: AppColors.textPrimary,
              height: 1.6,
            ),
          ),
        );
      },
    );
  }
}
