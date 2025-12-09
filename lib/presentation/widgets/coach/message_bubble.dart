import 'package:flutter/material.dart';
import '../../../domain/entities/message.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';

class MessageBubble extends StatelessWidget {
  final Message message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.type == "user";
    return Padding(
      padding: EdgeInsets.only(bottom: Responsive.spacing(context, 16)),
      child: Column(
        crossAxisAlignment: isUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: Responsive.width(context) * 0.7,
            ),
            padding: EdgeInsets.all(Responsive.spacing(context, 16)),
            decoration: BoxDecoration(
              color: isUser ? AppColors.primary : AppColors.cardBackground,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(Responsive.borderRadius(context, 20)),
                topRight: Radius.circular(Responsive.borderRadius(context, 20)),
                bottomLeft: isUser
                    ? Radius.circular(Responsive.borderRadius(context, 20))
                    : Radius.circular(Responsive.borderRadius(context, 4)),
                bottomRight: isUser
                    ? Radius.circular(Responsive.borderRadius(context, 4))
                    : Radius.circular(Responsive.borderRadius(context, 20)),
              ),
              boxShadow: [
                BoxShadow(
                  color: isUser
                      ? AppColors.primary.withOpacity(0.2)
                      : Colors.black.withOpacity(0.04),
                  offset: const Offset(0, 2),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Text(
              message.text,
              style: context.responsiveTextStyle(
                fontSize: 15,
                color: isUser ? Colors.white : AppColors.textPrimary,
                height: 1.5,
              ),
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 6)),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.spacing(context, 4),
            ),
            child: Text(
              message.time,
              style: context.responsiveTextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
