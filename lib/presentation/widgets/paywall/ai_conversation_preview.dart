import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class AiConversationPreview extends StatelessWidget {
  const AiConversationPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 12),
        ),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(Responsive.spacing(context, 8)),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 8),
                  ),
                ),
                child: Icon(
                  CustomIcons.sparkles,
                  color: AppColors.primary,
                  size: Responsive.iconSize(context, 20),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Text(
                'AI Conversation',
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 14),
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          _MessageBubble(
            text: 'What should I do now?',
            isUser: true,
          ),
          SizedBox(height: Responsive.spacing(context, 8)),
          _MessageBubble(
            text: 'Based on your schedule, focus on "Complete project proposal" for the next 25 minutes. It\'s your highest priority task.',
            isUser: false,
          ),
          SizedBox(height: Responsive.spacing(context, 8)),
          _MessageBubble(
            text: 'After that, take a 5-minute break, then tackle "Review emails" - it\'s quick and will give you momentum.',
            isUser: false,
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final String text;
  final bool isUser;

  const _MessageBubble({
    required this.text,
    required this.isUser,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.7,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.spacing(context, 12),
          vertical: Responsive.spacing(context, 10),
        ),
        decoration: BoxDecoration(
          color: isUser ? AppColors.primary : AppColors.lightBlue,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 12),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 13),
            fontWeight: FontWeight.w500,
            color: isUser ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

