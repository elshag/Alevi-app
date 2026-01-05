import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'dart:math' as math;
import '../../core/utils/responsive.dart';
import '../../core/injection/injection.dart';
import '../theme/app_colors.dart';
import '../widgets/common/close_button.dart' as custom;
import '../widgets/paywall/visual_preview_section.dart';
import '../../domain/stores/subscription_store.dart';

class PaywallScreen extends HookWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final subscriptionStore = getIt<SubscriptionStore>();
    final _pageController = usePageController();
    final _currentPage = useState(0);
    final _backgroundAnimationController = useAnimationController(
      duration: const Duration(seconds: 20),
    );
    final _pulseController = useAnimationController(
      duration: const Duration(seconds: 2),
    );
    final _fadeController = useAnimationController(
      duration: const Duration(milliseconds: 1500),
    );

    final _pulseAnimation = useMemoized(
      () => Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
      ),
      [_pulseController],
    );

    final _fadeAnimation = useMemoized(
      () => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut),
      ),
      [_fadeController],
    );

    useEffect(() {
      _backgroundAnimationController.repeat();
      _pulseController.repeat(reverse: true);
      _fadeController.forward();
      return null;
    }, []);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Animated background gradient
          AnimatedBuilder(
            animation: _backgroundAnimationController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    transform: GradientRotation(
                      _backgroundAnimationController.value * 2 * math.pi,
                    ),
                    colors: [
                      AppColors.background,
                      AppColors.lightBlue.withValues(alpha: 0.3),
                      AppColors.background,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              );
            },
          ),
          // Floating particles effect
          _FloatingParticles(controller: _backgroundAnimationController),
          // Main content
          SafeArea(
            child: AnimatedBuilder(
              animation: _fadeAnimation,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimation.value.clamp(0.0, 1.0),
                  child: Column(
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            Container(
                              margin: EdgeInsets.only(
                                top: Responsive.spacing(context, 16),
                                left: Responsive.spacing(context, 16),
                                right: Responsive.spacing(context, 16),
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  Responsive.borderRadius(context, 24),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(alpha: 0.15),
                                    blurRadius: 30,
                                    offset: const Offset(0, 8),
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  Responsive.borderRadius(context, 24),
                                ),
                                child: Stack(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.white.withValues(alpha: 0.9),
                                            AppColors.lightBlue.withValues(alpha: 0.6),
                                          ],
                                        ),
                                      ),
                                    ),
                                    // PageView content
                                    PageView(
                                      controller: _pageController,
                                      physics: const BouncingScrollPhysics(),
                                      onPageChanged: (index) {
                                        _currentPage.value = index;
                                      },
                                      children: [
                                        _ValuePropositionPage(
                                          pulseAnimation: _pulseAnimation,
                                        ),
                                        _FeaturesPreviewPage(),
                                        _TransformationPage(),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: Responsive.spacing(context, 24),
                              right: Responsive.spacing(context, 24),
                              child: custom.CloseButton(
                                onTap: () => Navigator.of(context).pop(),
                              ),
                            ),
                            Positioned(
                              bottom: Responsive.spacing(context, 16),
                              left: 0,
                              right: 0,
                              child: Center(
                                child: _EnhancedPageIndicator(
                                  currentPage: _currentPage.value,
                                  totalPages: 3,
                                  onPageTap: (index) {
                                    _pageController.animateToPage(
                                      index,
                                      duration: const Duration(milliseconds: 400),
                                      curve: Curves.easeInOutCubic,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: Responsive.horizontalPadding(context),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, -2),
                            ),
                          ],
                        ),
                        child: SafeArea(
                          top: false,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: Responsive.spacing(context, 12)),
                              _SocialProofBanner(),
                              SizedBox(height: Responsive.spacing(context, 16)),
                              _PricingSection(subscriptionStore: subscriptionStore),
                              SizedBox(height: Responsive.spacing(context, 12)),
                              _TrialInfo(),
                              SizedBox(height: Responsive.spacing(context, 16)),
                              _TrustIndicators(),
                              SizedBox(height: Responsive.spacing(context, 16)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingParticles extends StatelessWidget {
  final AnimationController controller;

  const _FloatingParticles({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _ParticlePainter(controller.value),
          child: Container(),
        );
      },
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final double animationValue;

  _ParticlePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 8; i++) {
      final angle = (animationValue * 2 * math.pi) + (i * math.pi / 4);
      final radius = size.width * 0.3;
      final x = size.width / 2 + math.cos(angle) * radius;
      final y = size.height / 2 + math.sin(angle) * radius * 0.5;

      canvas.drawCircle(
        Offset(x, y),
        3 + math.sin(animationValue * 2 * math.pi + i) * 2,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Enhanced Value Proposition Page
class _ValuePropositionPage extends StatelessWidget {
  final Animation<double> pulseAnimation;

  const _ValuePropositionPage({required this.pulseAnimation});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.horizontalPadding(context),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated icon with pulse effect
          AnimatedBuilder(
            animation: pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: pulseAnimation.value,
                child: Container(
                  padding: EdgeInsets.all(Responsive.spacing(context, 20)),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withValues(alpha: 0.7),
                      ],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.4),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.auto_awesome,
                    size: Responsive.iconSize(context, 56),
                    color: Colors.white,
                  ),
                ),
              );
            },
          ),
          SizedBox(height: Responsive.spacing(context, 24)),
          // Main headline with animation
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, 20 * (1 - value.clamp(0.0, 1.0))),
                  child: Text(
                    'Transform Your\nProductivity Today',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 32),
                      fontWeight: FontWeight.w900,
                      color: AppColors.textPrimary,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          // Subheadline
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, 20 * (1 - value.clamp(0.0, 1.0))),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.spacing(context, 24),
                      vertical: Responsive.spacing(context, 12),
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primary,
                          AppColors.primary.withValues(alpha: 0.8),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 16),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Text(
                      'AI plans your perfect day in seconds',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 16),
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: Responsive.spacing(context, 32)),
          // Benefits grid with staggered animation
          _AnimatedBenefitsGrid(),
        ],
      ),
    );
  }
}

// Animated Benefits Grid
class _AnimatedBenefitsGrid extends StatefulWidget {
  @override
  State<_AnimatedBenefitsGrid> createState() => _AnimatedBenefitsGridState();
}

class _AnimatedBenefitsGridState extends State<_AnimatedBenefitsGrid>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _animations = List.generate(
      3,
      (index) => Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            (index * 0.2).clamp(0.0, 1.0),
            (0.6 + (index * 0.2)).clamp(0.0, 1.0),
            curve: Curves.easeOutBack,
          ),
        ),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _AnimatedBenefitCard(
            animation: _animations[0],
            emoji: '🧠',
            title: 'AI Planning',
            description: 'Smart automation',
          ),
        ),
        SizedBox(width: Responsive.spacing(context, 10)),
        Expanded(
          child: _AnimatedBenefitCard(
            animation: _animations[1],
            emoji: '⏱',
            title: 'Priorities',
            description: 'Focus on what matters',
          ),
        ),
        SizedBox(width: Responsive.spacing(context, 10)),
        Expanded(
          child: _AnimatedBenefitCard(
            animation: _animations[2],
            emoji: '📊',
            title: 'Progress',
            description: 'Track your growth',
          ),
        ),
      ],
    );
  }
}

class _AnimatedBenefitCard extends StatelessWidget {
  final Animation<double> animation;
  final String emoji;
  final String title;
  final String description;

  const _AnimatedBenefitCard({
    required this.animation,
    required this.emoji,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final clampedValue = animation.value.clamp(0.0, 1.0);
        return Transform.scale(
          scale: 0.8 + (clampedValue * 0.2),
          child: Opacity(
            opacity: clampedValue,
            child: Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 16)),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white,
                    AppColors.lightBlue.withValues(alpha: 0.3),
                  ],
                ),
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 16),
                ),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    emoji,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 32),
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 8)),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 14),
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 4)),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 11),
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Enhanced Features Preview Page
class _FeaturesPreviewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.horizontalPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(Responsive.spacing(context, 10)),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha: 0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 12),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.visibility,
                  color: Colors.white,
                  size: Responsive.iconSize(context, 20),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Flexible(
                child: Text(
                  'See it in action',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 22),
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 20)),
          Expanded(
            child: const VisualPreviewSection(),
          ),
        ],
      ),
    );
  }
}

// New Transformation Page
class _TransformationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.horizontalPadding(context),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(Responsive.spacing(context, 10)),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.priorityLow,
                      AppColors.priorityLow.withValues(alpha: 0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 12),
                  ),
                ),
                child: Icon(
                  Icons.trending_up,
                  color: Colors.white,
                  size: Responsive.iconSize(context, 20),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Flexible(
                child: Text(
                  'Your transformation',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 22),
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 20)),
          Expanded(
            child: _TransformationTimeline(),
          ),
        ],
      ),
    );
  }
}

class _TransformationTimeline extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            AppColors.lightBlue.withValues(alpha: 0.4),
          ],
        ),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 20),
        ),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _TransformationStep(
            icon: Icons.rocket_launch,
            title: 'Week 1',
            description: 'AI learns your patterns',
            color: AppColors.primary,
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          _TransformationStep(
            icon: Icons.trending_up,
            title: 'Week 2-3',
            description: 'Productivity increases 40%',
            color: AppColors.priorityLow,
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          _TransformationStep(
            icon: Icons.auto_awesome,
            title: 'Month 1+',
            description: 'Master your time effortlessly',
            color: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _TransformationStep extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _TransformationStep({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(Responsive.spacing(context, 10)),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 12),
            ),
          ),
          child: Icon(icon, color: color, size: Responsive.iconSize(context, 20)),
        ),
        SizedBox(width: Responsive.spacing(context, 12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 4)),
              Text(
                description,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 13),
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        Icon(
          Icons.check_circle,
          color: color,
          size: Responsive.iconSize(context, 24),
        ),
      ],
    );
  }
}

// Enhanced Page Indicator
class _EnhancedPageIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageTap;

  const _EnhancedPageIndicator({
    required this.currentPage,
    required this.totalPages,
    required this.onPageTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 12),
        vertical: Responsive.spacing(context, 6),
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 20),
        ),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          totalPages,
          (index) => GestureDetector(
            onTap: () => onPageTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOutCubic,
              margin: EdgeInsets.symmetric(
                horizontal: Responsive.spacing(context, 3),
              ),
              width: currentPage == index
                  ? Responsive.spacing(context, 20)
                  : Responsive.spacing(context, 6),
              height: Responsive.spacing(context, 6),
              decoration: BoxDecoration(
                gradient: currentPage == index
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primary,
                          AppColors.primary.withValues(alpha: 0.7),
                        ],
                      )
                    : null,
                color: currentPage == index
                    ? null
                    : AppColors.border.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 4),
                ),
                boxShadow: currentPage == index
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                          spreadRadius: 0,
                        ),
                      ]
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Social Proof Banner
class _SocialProofBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 16),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 16),
        vertical: Responsive.spacing(context, 12),
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.priorityLow.withValues(alpha: 0.1),
            AppColors.primary.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 16),
        ),
        border: Border.all(
          color: AppColors.priorityLow.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people,
            color: AppColors.priorityLow,
            size: Responsive.iconSize(context, 18),
          ),
          SizedBox(width: Responsive.spacing(context, 8)),
          Text(
            'Join 50,000+ productive users',
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 13),
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 8)),
          Row(
            children: List.generate(
              5,
              (index) => Icon(
                Icons.star,
                color: AppColors.priorityMedium,
                size: Responsive.iconSize(context, 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Enhanced Pricing Section
class _PricingSection extends StatelessWidget {
  final SubscriptionStore subscriptionStore;

  const _PricingSection({required this.subscriptionStore});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              bottom: Responsive.spacing(context, 20),
            ),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: Responsive.spacing(context, 24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withValues(alpha: 0.6),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
                SizedBox(width: Responsive.spacing(context, 14)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Choose your plan',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 26),
                          fontWeight: FontWeight.w900,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 4)),
                      Text(
                        'Start your 7-day free trial today',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 14),
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _EnhancedPricingCard(
            title: 'Monthly',
            price: '\$4.99',
            period: '/month',
            isRecommended: false,
            isLoading: subscriptionStore.isLoading,
            onTap: () async {
              await subscriptionStore.purchaseSubscription('monthly');
              if (subscriptionStore.isSubscribed && context.mounted) {
                Navigator.of(context).pop();
              } else if (subscriptionStore.errorMessage != null &&
                  context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(subscriptionStore.errorMessage!),
                    backgroundColor: AppColors.priorityHigh,
                  ),
                );
              }
            },
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          _EnhancedPricingCard(
            title: 'Annual',
            price: '\$29.99',
            period: '/year',
            isRecommended: true,
            savings: 'Save 50%',
            badge: 'Most Popular',
            isLoading: subscriptionStore.isLoading,
            onTap: () async {
              await subscriptionStore.purchaseSubscription('annual');
              if (subscriptionStore.isSubscribed && context.mounted) {
                Navigator.of(context).pop();
              } else if (subscriptionStore.errorMessage != null &&
                  context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(subscriptionStore.errorMessage!),
                    backgroundColor: AppColors.priorityHigh,
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

// Enhanced Pricing Card
class _EnhancedPricingCard extends StatefulWidget {
  final String title;
  final String price;
  final String period;
  final bool isRecommended;
  final String? savings;
  final String? badge;
  final VoidCallback onTap;
  final bool isLoading;

  const _EnhancedPricingCard({
    required this.title,
    required this.price,
    required this.period,
    required this.isRecommended,
    this.savings,
    this.badge,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  State<_EnhancedPricingCard> createState() => _EnhancedPricingCardState();
}

class _EnhancedPricingCardState extends State<_EnhancedPricingCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        _controller.forward();
      },
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () {
        _controller.reverse();
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: 1.0 - (_controller.value * 0.02),
            child: Container(
              decoration: BoxDecoration(
                gradient: widget.isRecommended
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primary,
                          AppColors.primary.withValues(alpha: 0.8),
                        ],
                      )
                    : null,
                color: widget.isRecommended ? null : Colors.white,
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 20),
                ),
                border: Border.all(
                  color: widget.isRecommended
                      ? AppColors.primary
                      : AppColors.border,
                  width: widget.isRecommended ? 2.5 : 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.isRecommended
                        ? AppColors.primary.withValues(alpha: 0.3)
                        : AppColors.primary.withValues(alpha: 0.1),
                    blurRadius: widget.isRecommended ? 20 : 10,
                    offset: Offset(0, widget.isRecommended ? 8 : 4),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  if (widget.badge != null && widget.isRecommended)
                    Positioned(
                      top: -8,
                      right: 20,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: Responsive.spacing(context, 12),
                          vertical: Responsive.spacing(context, 4),
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.priorityMedium,
                              AppColors.priorityMedium.withValues(alpha: 0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(
                            Responsive.borderRadius(context, 12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.priorityMedium.withValues(alpha: 0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          widget.badge!,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 11),
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.all(Responsive.spacing(context, 24)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    widget.title,
                                    style: TextStyle(
                                      fontSize: Responsive.fontSize(context, 20),
                                      fontWeight: FontWeight.w800,
                                      color: widget.isRecommended
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                    ),
                                  ),
                                  if (widget.savings != null) ...[
                                    SizedBox(
                                        width: Responsive.spacing(context, 10)),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: Responsive.spacing(context, 10),
                                        vertical: Responsive.spacing(context, 6),
                                      ),
                                      decoration: BoxDecoration(
                                        color: widget.isRecommended
                                            ? Colors.white.withValues(alpha: 0.25)
                                            : AppColors.priorityLow
                                                .withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(
                                          Responsive.borderRadius(context, 10),
                                        ),
                                      ),
                                      child: Text(
                                        widget.savings!,
                                        style: TextStyle(
                                          fontSize:
                                              Responsive.fontSize(context, 12),
                                          fontWeight: FontWeight.w700,
                                          color: widget.isRecommended
                                              ? Colors.white
                                              : AppColors.priorityLow,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              SizedBox(height: Responsive.spacing(context, 8)),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.price,
                                    style: TextStyle(
                                      fontSize: Responsive.fontSize(context, 32),
                                      fontWeight: FontWeight.w900,
                                      color: widget.isRecommended
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                      ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                      top: Responsive.spacing(context, 6),
                                      left: Responsive.spacing(context, 4),
                                    ),
                                    child: Text(
                                      widget.period,
                                      style: TextStyle(
                                        fontSize: Responsive.fontSize(context, 15),
                                        fontWeight: FontWeight.w500,
                                        color: widget.isRecommended
                                            ? Colors.white.withValues(alpha: 0.9)
                                            : AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: Responsive.spacing(context, 16)),
                        widget.isLoading
                            ? SizedBox(
                                width: Responsive.iconSize(context, 24),
                                height: Responsive.iconSize(context, 24),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : Container(
                                padding: EdgeInsets.all(
                                  Responsive.spacing(context, 12),
                                ),
                                decoration: BoxDecoration(
                                  color: widget.isRecommended
                                      ? Colors.white.withValues(alpha: 0.2)
                                      : AppColors.primary.withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: widget.isRecommended
                                      ? Colors.white
                                      : AppColors.primary,
                                  size: Responsive.iconSize(context, 20),
                                ),
                              ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Enhanced Trial Info
class _TrialInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lightBlue,
            AppColors.primary.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 20),
        ),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(Responsive.spacing(context, 10)),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primary.withValues(alpha: 0.7),
                ],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.verified,
              color: Colors.white,
              size: Responsive.iconSize(context, 24),
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '7-day free trial',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 18),
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 4)),
                Text(
                  'Cancel anytime • No commitment • Full access',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 13),
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Trust Indicators
class _TrustIndicators extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 20),
        ),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _TrustItem(
            icon: Icons.lock,
            text: 'Secure',
          ),
          _TrustItem(
            icon: Icons.refresh,
            text: 'Cancel Anytime',
          ),
          _TrustItem(
            icon: Icons.support_agent,
            text: '24/7 Support',
          ),
        ],
      ),
    );
  }
}

class _TrustItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TrustItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: Responsive.iconSize(context, 20),
        ),
        SizedBox(height: Responsive.spacing(context, 6)),
        Text(
          text,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 11),
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
