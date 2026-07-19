import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/bloc/locale_cubit.dart';
import '../../../../core/bloc/theme_cubit.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/l10n/app_localizations.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 56.h, 20.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text(
                    l10n.settings,
                    style: GoogleFonts.fraunces(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // Language section
                  _SectionLabel(label: l10n.language),
                  SizedBox(height: 12.h),
                  const _LanguageSection(),

                  SizedBox(height: 24.h),

                  // Theme section
                  _SectionLabel(label: l10n.theme),
                  SizedBox(height: 12.h),
                  const _ThemeSection(),

                  SizedBox(height: 24.h),

                  // About section
                  _SectionLabel(label: l10n.aboutApp),
                  SizedBox(height: 12.h),
                  const _AboutSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Section Label ────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: GoogleFonts.inter(
        fontSize: 11.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.8,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.45),
      ),
    );
  }
}

// ─── Language Section ─────────────────────────────────────────

class _LanguageSection extends StatelessWidget {
  const _LanguageSection();

  static const _langs = [
    _LangItem(code: 'uz', native: "O'zbek", label: 'Uzbek'),
    _LangItem(code: 'ru', native: 'Русский', label: 'Russian'),
    _LangItem(code: 'en', native: 'English', label: 'English'),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentLocale = context.watch<LocaleCubit>().state.languageCode;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: colorScheme.outline),
      ),
      child: Column(
        children: List.generate(_langs.length, (i) {
          final lang = _langs[i];
          final isActive = currentLocale == lang.code;

          return Column(
            children: [
              if (i > 0)
                Divider(height: 1, color: colorScheme.outline),
              InkWell(
                onTap: () => context.read<LocaleCubit>().changeLocale(lang.code),
                borderRadius: BorderRadius.vertical(
                  top: i == 0 ? Radius.circular(AppColors.radiusXl) : Radius.zero,
                  bottom: i == _langs.length - 1
                      ? Radius.circular(AppColors.radiusXl)
                      : Radius.zero,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lang.native,
                            style: GoogleFonts.inter(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            lang.label,
                            style: GoogleFonts.inter(
                              fontSize: 12.sp,
                              color: colorScheme.onSurface.withValues(alpha: 0.45),
                            ),
                          ),
                        ],
                      ),
                      if (isActive)
                        Icon(
                          Icons.check_rounded,
                          size: 18.w,
                          color: AppColors.accentLight,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _LangItem {
  final String code;
  final String native;
  final String label;
  const _LangItem({required this.code, required this.native, required this.label});
}

// ─── Theme Section ────────────────────────────────────────────

class _ThemeSection extends StatelessWidget {
  const _ThemeSection();

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        _ThemeButton(
          label: l10n.day,
          icon: Icons.wb_sunny_rounded,
          isActive: themeMode == ThemeMode.light,
          onTap: () => context.read<ThemeCubit>().changeTheme('light'),
        ),
        SizedBox(width: 12.w),
        _ThemeButton(
          label: l10n.night,
          icon: Icons.nightlight_round,
          isActive: themeMode == ThemeMode.dark,
          onTap: () => context.read<ThemeCubit>().changeTheme('dark'),
        ),
      ],
    );
  }
}

class _ThemeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _ThemeButton({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.accentLight.withValues(alpha: 0.1)
                : colorScheme.surface,
            borderRadius: BorderRadius.circular(AppColors.radiusXl),
            border: Border.all(
              color: isActive ? AppColors.accentLight : colorScheme.outline,
              width: isActive ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 24.w,
                color: isActive
                    ? AppColors.accentLight
                    : colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              SizedBox(height: 8.h),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: isActive
                      ? AppColors.accentLight
                      : colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── About Section ────────────────────────────────────────────

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: colorScheme.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              gradient: AppColors.gradientSunset,
              borderRadius: BorderRadius.circular(AppColors.radiusMd),
            ),
            child: Icon(
              Icons.info_outline_rounded,
              size: 20.w,
              color: Colors.white,
            ),
          ),

          SizedBox(width: 12.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'QuoteFlow',
                  style: GoogleFonts.fraunces(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  l10n.appDescription,
                  style: GoogleFonts.inter(
                    fontSize: 13.sp,
                    color: colorScheme.onSurface.withValues(alpha: 0.5),
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  '${l10n.version} 1.0.0',
                  style: GoogleFonts.inter(
                    fontSize: 11.sp,
                    color: colorScheme.onSurface.withValues(alpha: 0.4),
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
