import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/day_range_store.dart';
import '../../domain/stores/task_store.dart';
import '../../core/injection/injection.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/services/app_navigator.dart';
import '../theme/app_colors.dart';
import '../widgets/day_range_editor.dart';

@RoutePage()
class DayRangeSetupPage extends HookWidget {
  final bool isInitialSetup;

  const DayRangeSetupPage({super.key, this.isInitialSetup = false});

  @override
  Widget build(BuildContext context) {
    final dayRangeStore = useMemoized(() => getIt<DayRangeStore>());
    final taskStore = useMemoized(() => getIt<TaskStore>());
    final appNavigator = useMemoized(() => getIt<AppNavigator>());
    final didSaveRef = useRef(false);

    useEffect(() {
      return () {
        if (!didSaveRef.value) {
          dayRangeStore.resetFromUser();
        }
      };
    }, const []);

    Future<void> handleSave() async {
      final success = await dayRangeStore.saveDayRange();

      if (!context.mounted) return;

      if (success) {
        didSaveRef.value = true;
        final startMinutes =
            dayRangeStore.startTime.hour * 60 + dayRangeStore.startTime.minute;
        final endMinutes =
            dayRangeStore.endTime.hour * 60 + dayRangeStore.endTime.minute;
        final movedCount = await taskStore.moveTasksOutsideDayRangeToNextDay(
          startMinutes,
          endMinutes,
        );

        if (!context.mounted) return;

        if (isInitialSetup) {
          appNavigator.pop();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                movedCount > 0
                    ? context.l10n.dayRangeSavedWithTasksMoved(movedCount)
                    : context.l10n.dayRangeSaved,
              ),
              backgroundColor: AppColors.primary,
            ),
          );
          appNavigator.pop();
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

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => appNavigator.pop(),
        ),
        title: Text(
          context.l10n.setYourDayRange,
          style: context.appTheme.title2,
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
                      style: context.appTheme.title2,
                    ),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    Text(
                      context.l10n.dayRangeDescription,
                      style: context.appTheme.body3,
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
                          : () => handleSave(),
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
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : Text(
                              context.l10n.saveDayRange,
                              style: context.appTheme.subtitle1,
                            ),
                    ),
                  ),
                  if (isInitialSetup) ...[
                    SizedBox(height: Responsive.spacing(context, 16)),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => appNavigator.pop(),
                        child: Text(
                          context.l10n.skip,
                          style: context.appTheme.body3,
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
