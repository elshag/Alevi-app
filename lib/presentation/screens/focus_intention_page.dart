import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/injection/injection.dart';
import '../../core/services/app_navigator.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/common/app_card.dart';

part 'focus_intention_page_components.dart';

@RoutePage()
class FocusIntentionPage extends HookWidget {
  final Function(String) onConfirm;
  final VoidCallback onCancel;

  const FocusIntentionPage({
    super.key,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final textController = useTextEditingController();
    final focusNode = useFocusNode();
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 600),
    );
    final fadeAnimation = useMemoized(
      () => CurvedAnimation(parent: animationController, curve: Curves.easeOut),
      [animationController],
    );
    final slideAnimation = useMemoized(
      () =>
          Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
            CurvedAnimation(
              parent: animationController,
              curve: Curves.easeOutCubic,
            ),
          ),
      [animationController],
    );
    final appNavigator = getIt<AppNavigator>();

    final hasTextNotifier = useValueNotifier(
      textController.text.trim().isNotEmpty,
    );
    final hasFocusNotifier = useValueNotifier(false);

    useEffect(() {
      animationController.forward();
      Future.microtask(() => focusNode.requestFocus());

      void textListener() {
        hasTextNotifier.value = textController.text.trim().isNotEmpty;
      }

      void focusListener() {
        hasFocusNotifier.value = focusNode.hasFocus;
      }

      textController.addListener(textListener);
      focusNode.addListener(focusListener);
      return () {
        textController.removeListener(textListener);
        focusNode.removeListener(focusListener);
      };
    }, []);

    void handleConfirm() {
      if (textController.text.trim().isNotEmpty) {
        onConfirm(textController.text.trim());
        appNavigator.pop();
      }
    }

    void handleCancel() {
      onCancel();
      appNavigator.pop();
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _FocusIntentionTitleBar(title: context.l10n.focusIntention),
            _FocusIntentionScrollContent(
              fadeAnimation: fadeAnimation,
              slideAnimation: slideAnimation,
              textController: textController,
              focusNode: focusNode,
              hasFocusNotifier: hasFocusNotifier,
            ),
            _FocusIntentionActionButtons(
              hasTextNotifier: hasTextNotifier,
              onConfirm: handleConfirm,
              onCancel: handleCancel,
            ),
          ],
        ),
      ),
    );
  }
}
