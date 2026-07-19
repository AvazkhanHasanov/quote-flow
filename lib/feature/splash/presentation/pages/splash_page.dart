import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/injector.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/utils/colors.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key, required this.storage});

  final StorageService storage;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  // Animation for quote and author
  late Animation<double> _opacity;
  late Animation<double> _offset;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));

    _opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOut),
      ),
    );

    _offset = Tween<double>(begin: 20, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOut),
      ),
    );

    _controller.forward();

    // 2500ms dan keyin navigate (biroz ko'proq vaqt beramiz o'qishga)
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      _navigate();
    });
  }

  void _navigate() {
    final isOnboarded = sl<StorageService>().getIsOnboarded();
    if (isOnboarded) {
      context.go('/home');
    } else {
      context.go('/onboarding');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.gradientDailyLight),
        child: Stack(
          children: [
            // Background blur circles
            Positioned(
              top: -80.h,
              left: -40.w,
              child: Container(
                width: 256.w,
                height: 256.w,
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.2)),
              ),
            ),
            Positioned(
              bottom: 40.h,
              right: -40.w,
              child: Container(
                width: 288.w,
                height: 288.w,
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.accentLight.withValues(alpha: 0.4)),
              ),
            ),

            // Content
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    return Opacity(
                      opacity: _opacity.value,
                      child: Transform.translate(
                        offset: Offset(0, _offset.value),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '"',
                              style: GoogleFonts.fraunces(fontSize: 64.sp, color: Colors.white.withValues(alpha: 0.3), height: 0.8),
                            ),
                            Text(
                              l10n.motiv,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.fraunces(fontSize: 32.sp, fontWeight: FontWeight.w600, color: Colors.white, height: 1.3),
                            ),
                            SizedBox(height: 24.h),
                            Text(
                              l10n.motivAuthor,
                              style: GoogleFonts.inter(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withValues(alpha: 0.8),
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
