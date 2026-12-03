// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'locale_controller.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  static const int _pageCount = 3;

  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _animateTo(int page) {
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    _pageController.animateToPage(
      page,
      duration: AppMotion.effective(
        context,
        reduceMotion ? Duration.zero : AppMotion.standard,
      ),
      curve: AppMotion.moveCurve,
    );
  }

  Future<void> _finish() async {
    await ref.read(onboardingCompleteProvider.notifier).complete();
    if (!mounted) return;
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final slides = <_OnboardingSlide>[
      _OnboardingSlide(
        image: 'assets/images/reference_onboarding_1.jpg',
        alignment: const Alignment(0, -0.16),
        title: l10n.onboardingTitle1,
        body: l10n.onboardingBody1,
      ),
      _OnboardingSlide(
        image: 'assets/images/reference_onboarding_2.jpg',
        alignment: const Alignment(0, -0.4),
        title: l10n.onboardingTitle2,
        body: l10n.onboardingBody2,
      ),
      _OnboardingSlide(
        image: 'assets/images/reference_onboarding_3.jpg',
        alignment: const Alignment(0, -0.44),
        title: l10n.onboardingTitle3,
        body: l10n.onboardingBody3,
      ),
    ];

    final isLast = _currentPage == _pageCount - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final safeInsets = MediaQuery.paddingOf(context);
          return Stack(
            fit: StackFit.expand,
            children: <Widget>[
              PositionedDirectional(
                top: 0,
                start: 0,
                end: 0,
                height: constraints.maxHeight * 0.62,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pageCount,
                  onPageChanged: (index) =>
                      setState(() => _currentPage = index),
                  itemBuilder: (context, index) =>
                      _OnboardingSlideView(slide: slides[index]),
                ),
              ),
              Positioned(
                left: 22,
                top: safeInsets.top + 22,
                child: TextButton(
                  onPressed: _finish,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.navy,
                    backgroundColor: Colors.white.withValues(alpha: 0.7),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(l10n.skip),
                ),
              ),
              Positioned(
                left: 26,
                right: 26,
                bottom: safeInsets.bottom + 30,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        slides[_currentPage].title,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SizedBox(
                        height: 76,
                        child: Text(
                          slides[_currentPage].body,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.onSurfaceMuted,
                            fontSize: 14.5,
                            height: 1.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      _DotsIndicator(count: _pageCount, current: _currentPage),
                      const SizedBox(height: AppSpacing.md),
                      PrimaryButton(
                        label: isLast
                            ? l10n.getStarted
                            : l10n.onboardingContinue,
                        onPressed: () {
                          if (isLast) {
                            _finish();
                          } else {
                            _animateTo(_currentPage + 1);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.image,
    required this.alignment,
    required this.title,
    required this.body,
  });

  final String image;
  final Alignment alignment;
  final String title;
  final String body;
}

class _OnboardingSlideView extends StatelessWidget {
  const _OnboardingSlideView({required this.slide});

  final _OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Image.asset(
          slide.image,
          fit: BoxFit.cover,
          alignment: slide.alignment,
          semanticLabel: slide.title,
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: <Color>[Colors.transparent, Colors.white],
              stops: <double>[0.45, 0.98],
            ),
          ),
        ),
      ],
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List<Widget>.generate(count, (index) {
          final selected = index == current;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              width: selected ? 24 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : const Color(0xFFCFDDE4),
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
            ),
          );
        }),
      ),
    );
  }
}
