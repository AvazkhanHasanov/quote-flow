import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/variables.dart';
import '../../../../core/injector.dart';
import '../../../../core/utils/colors.dart';
import '../../../favorites/presentation/bloc/favorites_bloc.dart';
import '../bloc/quotes_bloc.dart';
import '../bloc/quotes_state.dart';
import '../widgets/quote_card.dart';
import '../../../../core/l10n/app_localizations.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<QuotesBloc>()..add(QuotesFetchInitialDataEvent()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<QuotesBloc>().add(QuotesLoadMoreEvent());
    }
  }

  Future<void> _onRefresh() async {
    context.read<QuotesBloc>().add(QuotesFetchInitialDataEvent());
    await Future.delayed(const Duration(milliseconds: 800));
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateStr = _formatDate(now);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: _onRefresh,
              color: AppColors.accentLight,
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  // Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 56.h, 20.w, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dateStr,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.5),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'QuoteFlow',
                            style: GoogleFonts.fraunces(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.5,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 120.h),
                    sliver: BlocBuilder<QuotesBloc, QuotesState>(
                      builder: (context, state) {
                        if (state.status == Status.loading && state.quotesList == null) {
                          return SliverToBoxAdapter(
                            child: _SkeletonView(),
                          );
                        }

                        if (state.status == Status.error && state.quotesList == null) {
                          return SliverToBoxAdapter(
                            child: _ErrorView(
                              message: state.errorMessage ?? l10n.errorOccurred,
                              onRetry: () => context
                                  .read<QuotesBloc>()
                                  .add(QuotesFetchInitialDataEvent()),
                            ),
                          );
                        }

                        return BlocBuilder<FavoritesBloc, FavoritesState>(
                          builder: (context, favState) {
                            final favIds = favState.favorites.map((e) => e.id).toSet();

                            return SliverList(
                              delegate: SliverChildListDelegate([
                                // Daily Quote
                                _SectionLabel(label: l10n.dailyQuote),
                                SizedBox(height: 12.h),
                                if (state.randomQuote != null)
                                  QuoteCard(
                                    quote: state.randomQuote!,
                                    large: true,
                                    isFavorite: favIds.contains(state.randomQuote!.id),
                                    onTap: () => context.push(
                                      '/quote/${state.randomQuote!.id}',
                                    ),
                                    onFavoriteToggle: () {
                                      context.read<FavoritesBloc>().add(ToggleFavorite(state.randomQuote!));
                                    },
                                  ),

                                SizedBox(height: 32.h),

                                // All Quotes
                                _SectionLabel(label: l10n.allQuotes),
                                SizedBox(height: 12.h),
                                if (state.quotesList != null)
                                  ...state.quotesList!.quotes.map(
                                        (q) => Padding(
                                      padding: EdgeInsets.only(bottom: 16.h),
                                      child: QuoteCard(
                                        quote: q,
                                        isFavorite: favIds.contains(q.id),
                                        onTap: () => context.push('/quote/${q.id}'),
                                        onFavoriteToggle: () {
                                          context.read<FavoritesBloc>().add(ToggleFavorite(q));
                                        },
                                      ),
                                    ),
                                  ),

                                if (state.status == Status.loading)
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 20),
                                    child: Center(child: CircularProgressIndicator()),
                                  ),
                              ]),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Yanvar', 'Fevral', 'Mart', 'Aprel', 'May', 'Iyun',
      'Iyul', 'Avgust', 'Sentabr', 'Oktabr', 'Noyabr', 'Dekabr',
    ];
    const weekdays = [
      'Dushanba', 'Seshanba', 'Chorshanba',
      'Payshanba', 'Juma', 'Shanba', 'Yakshanba',
    ];
    final weekday = weekdays[date.weekday - 1];
    final month = months[date.month - 1];
    return '$weekday, ${date.day} $month';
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

// ─── Skeleton ─────────────────────────────────────────────────

class _SkeletonView extends StatefulWidget {
  @override
  State<_SkeletonView> createState() => _SkeletonViewState();
}

class _SkeletonViewState extends State<_SkeletonView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    _animation = Tween<double>(begin: -1, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _bone({double? height, double? width, double? radius}) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final base = isDark ? AppColors.mutedDark : AppColors.mutedLight;
        final shine = isDark
            ? AppColors.mutedDark.withValues(alpha: 0.5)
            : Colors.white.withValues(alpha: 0.8);

        return Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius ?? AppColors.radiusMd),
            gradient: LinearGradient(
              begin: Alignment(_animation.value - 1, 0),
              end: Alignment(_animation.value, 0),
              colors: [base, shine, base],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _bone(height: 220.h),
        SizedBox(height: 16.h),
        ...List.generate(
          3,
              (i) => Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: _bone(height: 160.h),
          ),
        ),
      ],
    );
  }
}

// ─── Error View ───────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 60.h),
        child: Column(
          children: [
            Icon(
              Icons.wifi_off_rounded,
              size: 48.w,
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.5),
              ),
            ),
            SizedBox(height: 24.h),
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accentLight,
              ),
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
