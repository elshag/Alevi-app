import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../core/services/onboarding_service.dart';
import '../../core/services/navigation_service.dart';
import '../../core/injection/injection.dart';
import '../../core/utils/responsive.dart';
import '../../core/constants/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/common/submit_button.dart';

class OnboardingScreen extends HookWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pageController = usePageController();
    final onboardingService = useMemoized(() => getIt<OnboardingService>());
    final navigationService = useMemoized(() => getIt<NavigationService>());
    final currentPage = useState<int>(0);
    final autoSwipeEnabled = useState<bool>(true);

    final fadeController = useAnimationController(
      duration: const Duration(milliseconds: 800),
    );
    final slideController = useAnimationController(
      duration: const Duration(milliseconds: 600),
    );

    final fadeAnimation = useMemoized(
      () => Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(parent: fadeController, curve: Curves.easeOut)),
      [fadeController],
    );

    final slideAnimation = useMemoized(
      () =>
          Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
            CurvedAnimation(
              parent: slideController,
              curve: Curves.easeOutCubic,
            ),
          ),
      [slideController],
    );

    void nextPage() {
      if (currentPage.value < 2) {
        pageController.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOutCubic,
        );
      }
    }

    Future<void> completeOnboarding() async {
      await onboardingService.completeOnboarding();
      navigationService.go(AppRoutes.home);
    }

    void onPageChanged(int index) {
      if (index != currentPage.value) {
        autoSwipeEnabled.value = false;
      }

      currentPage.value = index;
      fadeController
        ..reset()
        ..forward();
      slideController
        ..reset()
        ..forward();
    }

    useEffect(() {
      fadeController.forward();
      slideController.forward();

      void startAutoSwipe() {
        Future.delayed(const Duration(seconds: 4), () {
          if (currentPage.value < 2 && autoSwipeEnabled.value) {
            nextPage();
            startAutoSwipe();
          }
        });
      }

      startAutoSwipe();

      return null;
    }, [fadeController, slideController, currentPage, autoSwipeEnabled]);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(Responsive.spacing(context, 16)),
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: completeOnboarding,
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 16),
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: onPageChanged,
                physics: const BouncingScrollPhysics(),
                children: [
                  _OnboardingPage(
                    title: 'Welcome to Alevi',
                    description:
                        'Your personal productivity companion that helps you stay focused, organized, and achieve your goals.',
                    icon: Icons.rocket_launch,
                    color: AppColors.primary,
                    fadeAnimation: fadeAnimation,
                    slideAnimation: slideAnimation,
                  ),
                  _OnboardingPage(
                    title: 'Focus & Achieve',
                    description:
                        'Use our focus timer to eliminate distractions and complete your most important tasks with deep concentration.',
                    icon: Icons.psychology,
                    color: AppColors.eveningColor,
                    fadeAnimation: fadeAnimation,
                    slideAnimation: slideAnimation,
                  ),
                  _OnboardingPage(
                    title: 'Plan Your Success',
                    description:
                        'Organize your tasks, schedule your day, and get AI-powered insights to maximize your productivity.',
                    icon: Icons.auto_awesome,
                    color: AppColors.morningColor,
                    fadeAnimation: fadeAnimation,
                    slideAnimation: slideAnimation,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: Responsive.spacing(context, 24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    margin: EdgeInsets.symmetric(
                      horizontal: Responsive.spacing(context, 4),
                    ),
                    width: currentPage.value == index
                        ? Responsive.spacing(context, 24)
                        : Responsive.spacing(context, 8),
                    height: Responsive.spacing(context, 8),
                    decoration: BoxDecoration(
                      color: currentPage.value == index
                          ? AppColors.primary
                          : AppColors.border,
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 4),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                Responsive.spacing(context, 24),
                0,
                Responsive.spacing(context, 24),
                Responsive.spacing(context, 32),
              ),
              child: SubmitButton(
                text: currentPage.value == 2 ? 'Get Started' : 'Next',
                onPressed: () {
                  autoSwipeEnabled.value = false;
                  if (currentPage.value == 2) {
                    completeOnboarding();
                  } else {
                    nextPage();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;

  const _OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.fadeAnimation,
    required this.slideAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: slideAnimation,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.spacing(context, 32),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 1000),
                curve: Curves.elasticOut,
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Container(
                      width: Responsive.spacing(context, 120),
                      height: Responsive.spacing(context, 120),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        icon,
                        size: Responsive.iconSize(context, 64),
                        color: color,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: Responsive.spacing(context, 48)),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 32),
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 24)),
              Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
