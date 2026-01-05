import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import 'ai_conversation_preview.dart';
import 'whats_next_preview.dart';
import 'weekly_report_preview.dart';

class VisualPreviewSection extends StatelessWidget {
  const VisualPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AiConversationPreview(),
                  SizedBox(height: Responsive.spacing(context, 8)),
                  const WhatsNextPreview(),
                ],
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 8)),
            Expanded(
              child: const WeeklyReportPreview(),
            ),
          ],
        );
      },
    );
  }
}

