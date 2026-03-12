import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../domain/entities/message.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_icons.dart';

class MessageBubble extends HookWidget {
  final Message message;
  final VoidCallback? onTaskCreate;

  const MessageBubble({super.key, required this.message, this.onTaskCreate});

  @override
  Widget build(BuildContext context) {
    final isUser = message.type == "user";
    final heightController = useAnimationController(
      duration: const Duration(milliseconds: 280),
    );
    final heightFactor = useMemoized(
      () =>
          CurvedAnimation(parent: heightController, curve: Curves.easeOutCubic),
      [heightController],
    );
    useEffect(() {
      heightController.forward();
      return null;
    }, [heightController]);

    return Padding(
      padding: EdgeInsets.only(bottom: Responsive.spacing(context, 16)),
      child: SizeTransition(
        sizeFactor: heightFactor,
        axisAlignment: -1,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: isUser
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                constraints: BoxConstraints(
                  maxWidth: Responsive.width(context) * 0.7,
                ),
                padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                decoration: BoxDecoration(
                  color: isUser ? AppColors.primary : AppColors.cardBackground,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(
                      Responsive.borderRadius(context, 20),
                    ),
                    topRight: Radius.circular(
                      Responsive.borderRadius(context, 20),
                    ),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message.text,
                      style: context.responsiveTextStyle(
                        fontSize: 15,
                        color: isUser ? Colors.white : AppColors.textPrimary,
                        height: 1.5,
                      ),
                    ),
                    if (!isUser && message.taskSuggestion != null) ...[
                      SizedBox(height: Responsive.spacing(context, 12)),
                      _buildTaskCreationButton(context),
                    ],
                  ],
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
        ),
      ),
    );
  }

  Widget _buildTaskCreationButton(BuildContext context) {
    final suggestion = message.taskSuggestion!;
    return GestureDetector(
      onTap: onTaskCreate,
      child: Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 12)),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 12),
          ),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 8)),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 8),
                ),
              ),
              child: Icon(
                CustomIcons.plus,
                size: Responsive.iconSize(context, 18),
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    suggestion.title,
                    style: context.responsiveTextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (suggestion.description != null &&
                      suggestion.description!.isNotEmpty) ...[
                    SizedBox(height: Responsive.spacing(context, 4)),
                    Text(
                      suggestion.description!,
                      style: context.responsiveTextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: Responsive.iconSize(context, 16),
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
