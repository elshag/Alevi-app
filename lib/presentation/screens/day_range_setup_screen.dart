import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/day_range_store.dart';
import '../../core/injection/injection.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/services/navigation_service.dart';
import '../theme/app_colors.dart';
import '../widgets/day_range_editor.dart';

class DayRangeSetupScreen extends StatelessWidget {
  final bool isInitialSetup;
  final DayRangeStore dayRangeStore = getIt<DayRangeStore>();
  final NavigationService navigationService = getIt<NavigationService>();

  DayRangeSetupScreen({
    super.key,
    this.isInitialSetup = false,
  });

  Future<void> _handleSave(BuildContext context) async {
    final success = await dayRangeStore.saveDayRange();

    if (!context.mounted) return;

    if (success) {
      if (isInitialSetup) {
        navigationService.pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.dayRangeSaved),
            backgroundColor: AppColors.primary,
          ),
        );
        navigationService.pop();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            dayRangeStore.errorMessage ?? context.l10n.failedToSaveDayRange,
          ),
          backgroundColor: AppColors.priorityHigh,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: AppColors.textPrimary,
          ),
          onPressed: () => navigationService.pop(),
        ),
        title: Text(
          context.l10n.setYourDayRange,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 20),
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Observer(
          builder: (_) => SingleChildScrollView(
            padding: Responsive.horizontalPadding(context),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: Responsive.maxContentWidth(context),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: Responsive.spacing(context, 24)),
                  if (isInitialSetup) ...[
                    Text(
                      context.l10n.setYourDayRange,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 28),
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    Text(
                      context.l10n.dayRangeDescription,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 16),
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 32)),
                  ],
                  DayRangeEditor(
                    startTime: dayRangeStore.startTime,
                    endTime: dayRangeStore.endTime,
                    dailyEstimate: dayRangeStore.dailyEstimate,
                    onStartTimeChanged: (time) {
                      dayRangeStore.setStartTime(time);
                    },
                    onEndTimeChanged: (time) {
                      dayRangeStore.setEndTime(time);
                    },
                    onDailyEstimateChanged: (estimate) {
                      dayRangeStore.setDailyEstimate(estimate);
                    },
                  ),
                  SizedBox(height: Responsive.spacing(context, 32)),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: dayRangeStore.isLoading
                          ? null
                          : () => _handleSave(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.symmetric(
                          vertical: Responsive.spacing(context, 18),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            Responsive.borderRadius(context, 16),
                          ),
                        ),
                        elevation: 0,
                      ),
                      child: dayRangeStore.isLoading
                          ? SizedBox(
                              height: Responsive.fontSize(context, 20),
                              width: Responsive.fontSize(context, 20),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              context.l10n.saveDayRange,
                              style: TextStyle(
                                fontSize: Responsive.fontSize(context, 16),
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                  if (isInitialSetup) ...[
                    SizedBox(height: Responsive.spacing(context, 16)),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => navigationService.pop(),
                        child: Text(
                          context.l10n.skip,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 16),
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                  SizedBox(height: Responsive.spacing(context, 40)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

