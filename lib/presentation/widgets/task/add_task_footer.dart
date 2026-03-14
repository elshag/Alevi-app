part of '../../screens/add_task_page.dart';

class _AddTaskFooter extends StatelessWidget {
  final AddTaskStore store;
  final VoidCallback onSubmit;

  const _AddTaskFooter({required this.store, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: SafeArea(
        child: Observer(
          builder: (_) => SubmitButton(
            text: context.l10n.createTask,
            onPressed: store.canSubmit ? onSubmit : () {},
            enabled: store.canSubmit,
          ),
        ),
      ),
    );
  }
}
