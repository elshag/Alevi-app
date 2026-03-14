part of 'home_page.dart';

class _HomePageContent extends StatelessWidget {
  const _HomePageContent({required this.tabController});

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    final appNavigator = getIt<AppNavigator>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.maxContentWidth(context),
            ),
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(
                  child: AppHeader(
                    title: context.l10n.appTitle,
                    actionIcon: CustomIcons.sparkles,
                    onActionTap: () =>
                        appNavigator.navigate(const CoachRoute()),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: Responsive.horizontalPadding(context),
                    child: const ProgressCard(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(height: Responsive.spacing(context, 24)),
                ),
                const SliverToBoxAdapter(child: _QuickActionsSection()),
                SliverToBoxAdapter(
                  child: SizedBox(height: Responsive.spacing(context, 24)),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: Responsive.horizontalPadding(context),
                        child: SectionTitle(title: context.l10n.today),
                      ),
                      SizedBox(height: Responsive.spacing(context, 16)),
                      TabBar(
                        controller: tabController,
                        labelColor: AppColors.primary.withValues(alpha: 0.8),
                        dividerColor: Colors.transparent,
                        unselectedLabelColor: AppColors.textSecondary,
                        indicatorColor: AppColors.primary.withValues(
                          alpha: 0.8,
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelStyle: context.appTheme.subtitle1,
                        unselectedLabelStyle: context.appTheme.body3.copyWith(
                          color: context.appTheme.textSecondary,
                          fontWeight: FontWeight.normal,
                        ),
                        tabs: [
                          Tab(text: context.l10n.yourTasks),
                          Tab(text: context.l10n.tasksDone),
                        ],
                      ),
                      SizedBox(height: Responsive.spacing(context, 16)),
                    ],
                  ),
                ),
              ],
              body: TabBarView(
                controller: tabController,
                children: const [_ActiveTasksTab(), _CompletedTasksTab()],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: const CreateTaskFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
