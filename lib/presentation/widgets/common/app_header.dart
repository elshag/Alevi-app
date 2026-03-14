part of '../../screens/home_page.dart';

class _AppHeader extends StatelessWidget {
  const _AppHeader({required this.title, this.actionIcon, this.onActionTap});

  final String title;
  final IconData? actionIcon;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.horizontalPadding(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(title, style: context.appTheme.title4)),
          if (actionIcon != null && onActionTap != null) ...[
            _HeaderActionButton(icon: actionIcon!, onTap: onActionTap!),
          ],
        ],
      ),
    );
  }
}

class _HeaderActionButton extends StatelessWidget {
  const _HeaderActionButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Responsive.iconSize(context, 48),
        height: Responsive.iconSize(context, 48),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(Responsive.iconSize(context, 24)),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              offset: const Offset(0, 4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: Responsive.iconSize(context, 24),
        ),
      ),
    );
  }
}
