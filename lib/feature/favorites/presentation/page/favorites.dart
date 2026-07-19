import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/utils/colors.dart';
import '../../../quotes/presentation/widgets/quote_card.dart';
import '../bloc/favorites_bloc.dart';
import '../../../../core/l10n/app_localizations.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          final favorites = state.favorites;

          return Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    // Header
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(20.w, 56.h, 20.w, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.favorites,
                              style: GoogleFonts.fraunces(
                                fontSize: 28.sp,
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              l10n.favoritesCount(favorites.length),
                              style: GoogleFonts.inter(
                                fontSize: 13.sp,
                                color: colorScheme.onSurface.withValues(alpha: 0.45),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Content
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 120.h),
                      sliver: favorites.isEmpty
                          ? SliverToBoxAdapter(child: _EmptyView())
                          : SliverList(
                        delegate: SliverChildBuilderDelegate(
                              (context, i) => Padding(
                            padding: EdgeInsets.only(bottom: 16.h),
                            child: QuoteCard(
                              quote: favorites[i],
                              isFavorite: true,
                              onTap: () => context.push(
                                '/quote/${favorites[i].id}',
                              ),
                              onFavoriteToggle: () {
                                context.read<FavoritesBloc>().add(ToggleFavorite(favorites[i]));
                              },
                            ),
                          ),
                          childCount: favorites.length,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────

class _EmptyView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(top: 64.h),
      child: Column(
        children: [
          // Icon box
          Container(
            width: 96.w,
            height: 96.w,
            decoration: BoxDecoration(
              gradient: AppColors.gradientRose,
              borderRadius: BorderRadius.circular(AppColors.radius2xl),
              boxShadow: AppColors.shadowSoftLight,
            ),
            child: Icon(
              Icons.favorite_rounded,
              size: 40.w,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 24.h),

          Text(
            l10n.noFavorites,
            style: GoogleFonts.fraunces(
              fontSize: 22.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),

          SizedBox(height: 8.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              l10n.saveQuotesToSeeThem,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 13.sp,
                color: colorScheme.onSurface.withValues(alpha: 0.45),
                height: 1.5,
              ),
            ),
          ),

          SizedBox(height: 24.h),

          GestureDetector(
            onTap: () => context.go('/home'),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                l10n.viewQuotes,
                style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
