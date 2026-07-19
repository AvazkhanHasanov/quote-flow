import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/variables.dart';
import '../../../../core/injector.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/l10n/app_localizations.dart';

import '../../../favorites/presentation/bloc/favorites_bloc.dart';
import '../bloc/quotes_bloc.dart';
import '../bloc/quotes_state.dart';

class QuoteDetailPage extends StatelessWidget {
  final int quoteId;

  const QuoteDetailPage({super.key, required this.quoteId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<QuotesBloc>()..add(QuotesFetchByIdEvent(quoteId)),
      child: _QuoteDetailView(quoteId: quoteId),
    );
  }
}

class _QuoteDetailView extends StatefulWidget {
  final int quoteId;
  const _QuoteDetailView({required this.quoteId});

  @override
  State<_QuoteDetailView> createState() => _QuoteDetailViewState();
}

class _QuoteDetailViewState extends State<_QuoteDetailView> {
  String _initials(String name) {
    return name
        .split(' ')
        .take(2)
        .map((s) => s.isNotEmpty ? s[0] : '')
        .join()
        .toUpperCase();
  }

  Future<void> _share(BuildContext context, String content, String author) async {
    final l10n = AppLocalizations.of(context)!;
    final text = '"$content" — $author';
    try {
      await Clipboard.setData(ClipboardData(text: text));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.copied,
              style: GoogleFonts.inter(fontSize: 13.sp),
            ),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppColors.radiusMd),
            ),
            backgroundColor: AppColors.primaryLight,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<QuotesBloc, QuotesState>(
      builder: (context, state) {
        final quote = state.selectedQuote;

        if (state.status == Status.loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (quote == null) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.quoteNotFound,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  GestureDetector(
                    onTap: () => context.go('/home'),
                    child: Text(
                      l10n.backToHome,
                      style: TextStyle(color: AppColors.accentLight),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, favState) {
            final isFavorite = favState.favorites.any((e) => e.id == quote.id);
            const gradient = AppColors.gradientNight;
            final initials = _initials(quote.author);

            return Scaffold(
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Gradient header ──────────────────────────
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(gradient: gradient),
                      padding: EdgeInsets.fromLTRB(24.w, 56.h, 24.w, 40.h),
                      child: Stack(
                        children: [
                          // Back button
                          Positioned(
                            top: 0,
                            left: 0,
                            child: GestureDetector(
                              onTap: () => context.pop(),
                              child: Container(
                                padding: EdgeInsets.all(10.w),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_back_rounded,
                                  size: 18.w,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),

                          // Quote content
                          Padding(
                            padding: EdgeInsets.only(top: 52.h),
                            child: Column(
                              children: [
                                Text(
                                  '"',
                                  style: GoogleFonts.fraunces(
                                    fontSize: 56.sp,
                                    color: Colors.white.withValues(alpha: 0.3),
                                    height: 0.8,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  quote.quote,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.fraunces(
                                    fontSize: 26.sp,
                                    color: Colors.white,
                                    height: 1.4,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ── Body ─────────────────────────────────────
                    Padding(
                      padding: EdgeInsets.fromLTRB(24.w, 32.h, 24.w, 48.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Author row
                          Row(
                            children: [
                              // Avatar
                              Container(
                                width: 56.w,
                                height: 56.w,
                                decoration: BoxDecoration(
                                  gradient: AppColors.gradientDailyLight,
                                  shape: BoxShape.circle,
                                  boxShadow: AppColors.shadowSoftLight,
                                ),
                                child: Center(
                                  child: Text(
                                    initials,
                                    style: GoogleFonts.fraunces(
                                      fontSize: 18.sp,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(width: 16.w),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      quote.author,
                                      style: GoogleFonts.fraunces(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 40.h),

                          // Action buttons
                          Row(
                            children: [
                              // Favorite button
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    context.read<FavoritesBloc>().add(ToggleFavorite(quote));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          !isFavorite ? l10n.saved : l10n.removed,
                                          style: GoogleFonts.inter(fontSize: 13.sp),
                                        ),
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              AppColors.radiusMd),
                                        ),
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: EdgeInsets.symmetric(vertical: 16.h),
                                    decoration: BoxDecoration(
                                      color: isFavorite
                                          ? AppColors.accentLight
                                          : colorScheme.surface,
                                      borderRadius:
                                      BorderRadius.circular(99),
                                      border: isFavorite
                                          ? null
                                          : Border.all(color: colorScheme.outline),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          isFavorite
                                              ? Icons.favorite_rounded
                                              : Icons.favorite_border_rounded,
                                          size: 16.w,
                                          color: isFavorite
                                              ? Colors.white
                                              : colorScheme.onSurface,
                                        ),
                                        SizedBox(width: 8.w),
                                        Text(
                                          isFavorite ? l10n.saved : l10n.save,
                                          style: GoogleFonts.inter(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: isFavorite
                                                ? Colors.white
                                                : colorScheme.onSurface,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(width: 12.w),

                              // Share button
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => _share(context, quote.quote, quote.author),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 16.h),
                                    decoration: BoxDecoration(
                                      color: colorScheme.primary,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.share_rounded,
                                          size: 16.w,
                                          color: colorScheme.onPrimary,
                                        ),
                                        SizedBox(width: 8.w),
                                        Text(
                                          l10n.share,
                                          style: GoogleFonts.inter(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: colorScheme.onPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
