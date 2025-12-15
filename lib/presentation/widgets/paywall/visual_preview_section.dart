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
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AiConversationPreview(),
              SizedBox(height: Responsive.spacing(context, 12)),
              const WhatsNextPreview(),
              SizedBox(height: Responsive.spacing(context, 12)),
              const WeeklyReportPreview(),
            ],
          ),
        );
      },
    );
  }
}

