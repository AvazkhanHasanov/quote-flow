import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/injector.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/l10n/app_localizations.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int _step = 0;

  void _finish() async {
    await sl<StorageService>().saveIsOnboarded(true);
    if (mounted) context.go('/home');
  }

  void _next() {
    if (_step < 2) {
      setState(() => _step++);
    } else {
      _finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final List<_OnboardingSlide> slides = [
      _OnboardingSlide(
        icon: Icons.auto_awesome_rounded,
        gradient: AppColors.gradientSunset,
        titleKey: l10n.dailyInspiration,
        bodyKey: l10n.dailyInspirationDesc,
      ),
      _OnboardingSlide(
        icon: Icons.favorite_rounded,
        gradient: AppColors.gradientRose,
        titleKey: l10n.saveFavorites,
        bodyKey: l10n.saveFavoritesDesc,
      ),
      _OnboardingSlide(
        icon: Icons.language_rounded,
        gradient: AppColors.gradientOcean,
        titleKey: l10n.threeLanguages,
        bodyKey: l10n.threeLanguagesDesc,
      ),
    ];
    final slide = slides[_step];
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.all(20.w),
                child: GestureDetector(
                  onTap: _finish,
                  child: Text(
                    l10n.skip,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.5),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),

            // Slide content
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    // Icon box — animated
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.08),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: Container(
                        key: ValueKey(_step),
                        width: double.infinity,
                        constraints: BoxConstraints(maxWidth: 320.w),
                        decoration: BoxDecoration(
                          gradient: slide.gradient,
                          borderRadius: BorderRadius.circular(AppColors.radius3xl),
                          boxShadow: AppColors.shadowSoftLight,
                        ),
                        child: Icon(
                          slide.icon,
                          size: 112.w,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    SizedBox(height: 40.h),

                    // Text — animated
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.06),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: const Interval(0.1, 1.0),
                              ),
                            ),
                            child: child,
                          ),
                        );
                      },
                      child: Column(
                        key: ValueKey('text$_step'),
                        children: [
                          Text(
                            slide.titleKey,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.fraunces(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w600,
                              height: 1.25,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            slide.bodyKey,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurface.withValues(alpha: 0.55),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom — dots + button
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 40.h),
              child: Column(
                children: [
                  // Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(slides.length, (i) {
                      final isActive = i == _step;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        height: 6.h,
                        width: isActive ? 32.w : 6.w,
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppColors.accentLight
                              : colorScheme.outline,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: 24.h),

                  // Next / Get Started button
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _next,
                      style: FilledButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                      label: Text(
                        _step < 2 ? l10n.next : l10n.getStarted,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.onPrimary,
                        ),
                      ),
                      icon: Icon(Icons.arrow_forward_rounded, size: 18.w),
                      iconAlignment: IconAlignment.end,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlide {
  final IconData icon;
  final LinearGradient gradient;
  final String titleKey;
  final String bodyKey;

  const _OnboardingSlide({
    required this.icon,
    required this.gradient,
    required this.titleKey,
    required this.bodyKey,
  });
}
