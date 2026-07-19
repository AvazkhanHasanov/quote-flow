import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/utils/colors.dart';
import '../../domain/entities/quote_entity.dart';

class QuoteCard extends StatelessWidget {
  final QuoteEntity quote;
  final bool large;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const QuoteCard({
    super.key,
    required this.quote,
    this.large = false,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    // API taglarni qaytarmaydi, shuning uchun default gradient ishlatamiz
    const gradient = AppColors.gradientNight;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(large ? 24.w : 18.w),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(AppColors.radius2xl),
          boxShadow: AppColors.shadowSoftLight,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '"',
                    style: GoogleFonts.fraunces(
                      fontSize: large ? 48.sp : 32.sp,
                      color: Colors.white.withValues(alpha: 0.3),
                      height: 0.8,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onFavoriteToggle,
                  child: Icon(
                    isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: Colors.white,
                    size: 20.w,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            Text(
              quote.quote,
              maxLines: large ? 5 : 3,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.fraunces(
                fontSize: large ? 22.sp : 17.sp,
                color: Colors.white,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Container(
                  width: 24.w,
                  height: 24.w,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      quote.author[0],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    quote.author,
                    style: GoogleFonts.inter(
                      fontSize: 12.sp,
                      color: Colors.white.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
