import 'package:dummy_shop/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/primary_button.dart';
import '../../data/models/onboarding_data.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/onboarding_page.dart';
import '../widgets/page_indicator.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();

  Future<void> _nextPage() async {
    final currentPage = ref.read(onboardingPageProvider);

    if (currentPage == onboardingPages.length - 1) {
      final completeOnboarding =
      ref.read(completeOnboardingProvider);

      await completeOnboarding();

      if (mounted) {
        context.go('/login');
      }
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentPage = ref.watch(onboardingPageProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () async {
                    final completeOnboarding =
                    ref.read(completeOnboardingProvider);

                    await completeOnboarding();

                    if (mounted) {
                      context.go('/login');
                    }
                  },
                  child: Text("Skip",
                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,
                  ),),
                ),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingPages.length,
                onPageChanged: (index) {
                  ref
                      .read(onboardingPageProvider.notifier)
                      .state = index;
                },
                itemBuilder: (context, index) {
                  final page = onboardingPages[index];

                  return OnboardingPage(
                    image: page.image,
                    title: page.title,
                    subtitle: page.subtitle,
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingPages.length,
                    (index) => PageIndicator(
                  isActive: currentPage == index,
                ),
              ),
            ),

            SizedBox(height: 30),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: PrimaryButton(
                text: currentPage == onboardingPages.length - 1
                    ? "Get Started"
                    : "Next",
                onPressed: _nextPage,
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

}