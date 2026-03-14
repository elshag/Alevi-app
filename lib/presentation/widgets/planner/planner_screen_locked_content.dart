part of planner_screen;

class _PlannerLockedContent extends StatelessWidget {
  const _PlannerLockedContent();

  @override
  Widget build(BuildContext context) {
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
                      context.l10n.pleaseLoginToAccessPlanner,
                      style: context.appTheme.body3.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 8)),
                    Text(
                      context.l10n.loginToViewSchedule,
                      style: context.appTheme.body3.copyWith(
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
}
