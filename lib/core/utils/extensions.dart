import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../l10n/app_localizations.dart';
import 'colors.dart';

extension SizeExtension on num {
  Widget get height => SizedBox(height: toDouble().h);

  Widget get width => SizedBox(width: toDouble().w);
}

extension PaddingExtension on Widget {
  Widget paddingAll(double value) => Padding(
    padding: EdgeInsets.all(value.r),
    child: this,
  );

  Widget paddingSymmetric({double horizontal = 0, double vertical = 0}) => Padding(
    padding: EdgeInsets.symmetric(horizontal: horizontal.w, vertical: vertical.h),
    child: this,
  );

  Widget paddingOnly({double left = 0, double right = 0, double top = 0, double bottom = 0}) => Padding(
    padding: EdgeInsets.only(left: left.w, right: right.w, top: top.h, bottom: bottom.h),
    child: this,
  );
}

extension ContextExtensions on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;

  TextTheme get typography => Theme.of(this).textTheme;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // bool get isDark => Theme.of(this).brightness == Brightness.dark;

  AppLocalizations get string => AppLocalizations.of(this)!;

  Locale get locale => Localizations.localeOf(this);

  double calculateAspectRatio() {
    // Get screen width and calculate available width for each item
    final screenWidth = width;
    final availableWidth = screenWidth - (40.w + 90.h); // Total padding + spacing
    final itemWidth = availableWidth / 2; // Width per item in 2-column grid

    // Calculate desired height based on your design
    // Image section: ~60% of height, Content section: ~40% of height
    final imageHeight = itemWidth * 0.6; // Image takes 60% of item width
    final contentHeight = this.height * 0.2; // Fixed content height for text, price, button
    final totalHeight = imageHeight + contentHeight;

    return itemWidth / totalHeight;
  }
}

extension RippleTapExtension on Widget {
  Widget withRipple({
    required VoidCallback onTap,
    Color? splashColor,
    Color? highlightColor,
    Function(bool?)? onHighlightChanged,
    Color? materialColor,
    ShapeBorder? shapeBorder,
    EdgeInsetsGeometry? padding,
    BorderRadius? borderRadius,
  }) {
    return Material(
      color: materialColor ?? Colors.transparent,
      shape: shapeBorder,
      child: InkWell(
        onTap: onTap,
        customBorder: shapeBorder,
        borderRadius: borderRadius,
        onHighlightChanged: onHighlightChanged,
        splashColor: splashColor,
        highlightColor: highlightColor,
        child: Padding(padding: padding ?? EdgeInsets.zero, child: this),
      ),
    );
  }
}
// color_scheme_ext.dart
