import 'package:alevi/domain/stores/auth_store.dart';
import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/entities/task_status.dart';
import '../../core/injection/injection.dart';
import '../../core/services/analytics_events.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/app_navigator.dart';
import '../../core/services/app_date_service.dart';
import '../../core/utils/tracked_bottom_sheet.dart';
import '../navigation/app_router.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/common/section_title.dart';
import '../widgets/home/progress_card.dart';
import '../widgets/home/task_item.dart';
import '../widgets/home/quick_action_card.dart';
import '../widgets/task/task_estimate_modal.dart';
import '../widgets/task/unfinished_tasks_modal.dart';
import '../widgets/custom_icons.dart';
import '../widgets/common/create_task_fab.dart';

part '../widgets/home/home_page_content.dart';
part '../widgets/home/home_page_components.dart';
part '../widgets/home/home_page_empty_state.dart';
part '../widgets/common/app_header.dart';

@RoutePage()
class HomePage extends HookWidget {
  final TaskStore taskStore = getIt<TaskStore>();
  final _appDateService = getIt<AppDateService>();

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final hasShownModal = useRef<bool>(false);
    final tabController = useTabController(initialLength: 2);

    useEffect(() {
      Future.microtask(() async {
        if (hasShownModal.value) return;

        final now = DateTime.now();
        final lastOpenDate = await _appDateService.getLastAppOpenDate();
        final isNewDay = _appDateService.isNewDay(now, lastOpenDate);

        await _appDateService.updateLastAppOpenDate(now);

        if (isNewDay) {
          Future.delayed(const Duration(milliseconds: 500), () {
            if (!context.mounted || hasShownModal.value) return;

            final unfinishedTasks = taskStore.unfinishedPreviousDayTasks;
            if (unfinishedTasks.isNotEmpty && context.mounted) {
              hasShownModal.value = true;
              showTrackedModalBottomSheet(
                context: context,
                modalName: 'unfinished_tasks_modal_sheet',
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (modalContext) => UnfinishedTasksModal(
                  tasks: unfinishedTasks,
                  onDismiss: () {
                    Navigator.of(modalContext).pop();
                  },
                ),
              );
            }
          });
        }
      });
      return null;
    }, []);

    return _HomePageContent(tabController: tabController);
  }
}
