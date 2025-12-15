import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../core/utils/responsive.dart';
import '../../core/injection/injection.dart';
import '../theme/app_colors.dart';
import '../widgets/common/close_button.dart' as custom;
import '../widgets/paywall/pricing_card.dart';
import '../widgets/paywall/visual_preview_section.dart';
import '../../domain/stores/subscription_store.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final subscriptionStore = getIt<SubscriptionStore>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: Responsive.spacing(context, 16),
                right: Responsive.spacing(context, 16),
              ),
              child: Align(
                alignment: Alignment.topRight,
                child: custom.CloseButton(
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  _StoryPage1(),
                  _StoryPage2(),
                ],
              ),
            ),
            _PageIndicator(
              currentPage: _currentPage,
              totalPages: 2,
            ),
            SizedBox(height: Responsive.spacing(context, 12)),
            Padding(
              padding: Responsive.horizontalPadding(context),
              child: _PricingSection(subscriptionStore: subscriptionStore),
            ),
            SizedBox(height: Responsive.spacing(context, 12)),
            Padding(
              padding: Responsive.horizontalPadding(context),
              child: _TrialInfo(),
            ),
            SizedBox(height: Responsive.spacing(context, 16)),
          ],
        ),
      ),
    );
  }
}

class _StoryPage1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.horizontalPadding(context),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: _BigPromise(),
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 24)),
          Expanded(
            flex: 3,
            child: _BenefitsSection(),
          ),
        ],
      ),
    );
  }
}

class _StoryPage2 extends StatelessWidget {
  const _StoryPage2();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.horizontalPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(
              bottom: Responsive.spacing(context, 20),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(Responsive.spacing(context, 8)),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 8),
                    ),
                  ),
                  child: Icon(
                    Icons.visibility,
                    color: AppColors.primary,
                    size: Responsive.iconSize(context, 20),
                  ),
                ),
                SizedBox(width: Responsive.spacing(context, 12)),
                Text(
                  'See it in action',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 24),
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: const VisualPreviewSection(),
          ),
        ],
      ),
    );
  }
}

class _BigPromise extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(Responsive.spacing(context, 20)),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.auto_awesome,
            size: Responsive.iconSize(context, 56),
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 24)),
        Text(
          'Stop guessing\nwhat to do next',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 32),
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            height: 1.2,
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 16)),
        Container(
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
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Text(
            'Let AI plan your day in seconds',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 18),
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _BenefitsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 24),
        ),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: Responsive.spacing(context, 24),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Text(
                'What you\'ll get',
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 22),
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 20)),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _EnhancedBenefitItem(
                  emoji: '🧠',
                  title: 'AI Planning',
                  description: 'Your day planned in seconds',
                ),
                _EnhancedBenefitItem(
                  emoji: '⏱',
                  title: 'Clear Priorities',
                  description: 'Know exactly what to do next',
                ),
                _EnhancedBenefitItem(
                  emoji: '🔥',
                  title: 'Less Stress',
                  description: 'More progress, less burnout',
                ),
                _EnhancedBenefitItem(
                  emoji: '📊',
                  title: 'Track Progress',
                  description: 'See your focus improve weekly',
                ),
                _EnhancedBenefitItem(
                  emoji: '🌙',
                  title: 'End with Clarity',
                  description: 'No more guilt at day\'s end',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EnhancedBenefitItem extends StatelessWidget {
  final String emoji;
  final String title;
  final String description;

  const _EnhancedBenefitItem({
    required this.emoji,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(Responsive.spacing(context, 10)),
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 12),
            ),
          ),
          child: Text(
            emoji,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 24),
            ),
          ),
        ),
        SizedBox(width: Responsive.spacing(context, 16)),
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
              SizedBox(height: Responsive.spacing(context, 2)),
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
      ],
    );
  }
}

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
              bottom: Responsive.spacing(context, 16),
            ),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: Responsive.spacing(context, 20),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(width: Responsive.spacing(context, 12)),
                Text(
                  'Choose your plan',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 22),
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          PricingCard(
            title: 'Monthly',
            price: '\$4.99',
            period: '/month',
            isRecommended: false,
            isLoading: subscriptionStore.isLoading,
            onTap: () async {
              await subscriptionStore.purchaseSubscription('monthly');
              if (subscriptionStore.isSubscribed && context.mounted) {
                Navigator.of(context).pop();
              } else if (subscriptionStore.errorMessage != null && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(subscriptionStore.errorMessage!),
                    backgroundColor: AppColors.priorityHigh,
                  ),
                );
              }
            },
          ),
          SizedBox(height: Responsive.spacing(context, 12)),
          PricingCard(
            title: 'Annual',
            price: '\$29.99',
            period: '/year',
            isRecommended: true,
            savings: 'Save 50%',
            isLoading: subscriptionStore.isLoading,
            onTap: () async {
              await subscriptionStore.purchaseSubscription('annual');
              if (subscriptionStore.isSubscribed && context.mounted) {
                Navigator.of(context).pop();
              } else if (subscriptionStore.errorMessage != null && context.mounted) {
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

class _TrialInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lightBlue,
            AppColors.lightBlue.withValues(alpha: 0.5),
          ],
        ),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 16),
        ),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(Responsive.spacing(context, 8)),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.verified,
              color: AppColors.primary,
              size: Responsive.iconSize(context, 20),
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 12)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '7-day free trial',
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              Text(
                'Cancel anytime • No commitment',
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 12),
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  const _PageIndicator({
    required this.currentPage,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalPages,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: EdgeInsets.symmetric(
            horizontal: Responsive.spacing(context, 4),
          ),
          width: currentPage == index
              ? Responsive.spacing(context, 32)
              : Responsive.spacing(context, 8),
          height: Responsive.spacing(context, 8),
          decoration: BoxDecoration(
            color: currentPage == index
                ? AppColors.primary
                : AppColors.border,
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 4),
            ),
          ),
        ),
      ),
    );
  }
}
