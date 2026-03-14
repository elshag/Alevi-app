part of '../../screens/home_page.dart';

class _EmptyTasksPlaceholder extends StatelessWidget {
  const _EmptyTasksPlaceholder({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Responsive.spacing(context, 24)),
      child: Center(
        child: Text(
          message,
          style: context.appTheme.body3Secondary,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
