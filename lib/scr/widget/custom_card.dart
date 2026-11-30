import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final Color? color;

  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  final Color? borderColor;
  final double borderWidth;

  final List<BoxShadow>? boxShadow;

  final VoidCallback? onTap;

  const CustomCard({
    super.key,
    required this.child,
    this.color,
    this.padding,
    this.borderRadius,
    this.borderColor,
    this.borderWidth = 1,
    this.boxShadow,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Widget card = Container(
      width: double.infinity,
      padding:
          padding ?? EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: color ?? (isDark ? AppColors.darkCard : AppColors.card),
        borderRadius: BorderRadius.circular((borderRadius ?? 20).r),
        border: Border.all(
          color: borderColor ?? AppColors.primaryLight.withOpacity(0.12),
          width: borderWidth,
        ),
        boxShadow:
            boxShadow ??
            [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
      ),
      child: child,
    );

    if (onTap == null) {
      return card;
    }

    return GestureDetector(onTap: onTap, child: card);
  }
}
