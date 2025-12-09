import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/planner_store.dart';
import '../../domain/stores/auth_store.dart';
import '../../core/injection/injection.dart';
import '../../core/utils/responsive.dart';
import '../theme/app_colors.dart';
import '../widgets/planner/planner_header.dart';
import '../widgets/planner/calendar_strip.dart';
import '../widgets/planner/ai_insight_card.dart';
import '../widgets/planner/schedule_section.dart';
import '../widgets/auth/login_modal.dart';

class PlannerScreen extends StatefulWidget {
  final PlannerStore plannerStore;

  const PlannerScreen({super.key, required this.plannerStore});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  final _authStore = getIt<AuthStore>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuthentication();
    });
  }

  void _checkAuthentication() {
    if (!_authStore.isAuthenticated && mounted) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => const LoginModal(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final dates = List.generate(7, (i) {
      return DateTime.now().subtract(Duration(days: 3 - i));
    });

    return Observer(
      builder: (_) {
        if (!_authStore.isAuthenticated) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  const PlannerHeader(),
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: Responsive.iconSize(context, 64),
                            color: AppColors.textSecondary,
                          ),
                          SizedBox(height: Responsive.spacing(context, 16)),
                          Text(
                            'Please login to access Planner',
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 18),
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: Responsive.spacing(context, 8)),
                          Text(
                            'Login to view and optimize your schedule',
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 14),
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                const PlannerHeader(),
                CalendarStrip(plannerStore: widget.plannerStore, dates: dates),
                SizedBox(height: Responsive.spacing(context, 24)),
                Expanded(
                  child: SingleChildScrollView(
                    padding: Responsive.horizontalPadding(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const AiInsightCard(),
                        Observer(
                          builder: (_) => Column(
                            children: widget.plannerStore.schedule
                                .map(
                                  (section) =>
                                      ScheduleSection(section: section),
                                )
                                .toList(),
                          ),
                        ),
                        SizedBox(height: Responsive.spacing(context, 100)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
