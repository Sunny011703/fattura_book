import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/theme_controller.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class WidgetHelper {
  WidgetHelper._();

  static Widget buildToggleButton({
    required String label,
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isActive ? AppColors.darkBackground : Colors.transparent,
          borderRadius: BorderRadius.circular(13.r),
          border: Border.all(
            color: isActive
                ? AppColors.primary.withOpacity(0.18)
                : Colors.transparent,
          ),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18.sp,
                color: isActive
                    ? AppColors.darkForeground
                    : AppColors.darkMutedForeground,
              ),
              SizedBox(width: 7.w),
              CustomText(
                text: label,
                fontSize: 13.5,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive
                    ? AppColors.darkForeground
                    : AppColors.darkMutedForeground,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget buildMonthSelector({
    required BuildContext context,
    String text = 'This Month',
    IconData icon = Iconsax.calendar,
    VoidCallback? onTap,
    Color? backgroundColor,
    Color? borderColor,
    Color? iconColor,
    Color? textColor,
  }) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color finalBackgroundColor = backgroundColor ?? AppColors.primary;
    final Color finalBorderColor = borderColor ?? AppColors.primaryLight;
    final Color finalContentColor = iconColor ?? textColor ?? (isDark ? AppColors.darkForeground : AppColors.black);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 9.h),
          decoration: BoxDecoration(
            color: finalBackgroundColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: finalBorderColor, width: 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18.sp, color: finalContentColor),

              SizedBox(width: 7.w),

              Flexible(
                child: CustomText(
                  text: text,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: textColor ?? finalContentColor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              SizedBox(width: 5.w),

              Icon(
                Iconsax.arrow_down_1,
                size: 14.sp,
                color: textColor ?? finalContentColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget buildSummaryCard({
    required BuildContext context,
    required String title,
    required String amount,
    required IconData icon,
    String? subtitle,
    Color? iconColor,
    Color? iconBackgroundColor,
    Color? amountColor,
    Color? cardColor,
    double? height,
    VoidCallback? onTap,
  }) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: (height ?? 125).h,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
        decoration: BoxDecoration(
          color: cardColor ?? (isDark ? AppColors.darkCard : AppColors.card),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.primaryLight.withOpacity(0.12),
            width: 1,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: title,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.darkMutedForeground
                        : AppColors.grey,
                    letterSpacing: 0.3,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 10.h),

                  CustomText(
                    text: amount,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: amountColor ?? (isDark ? AppColors.darkForeground : AppColors.greyDark),
                    letterSpacing: -0.8,
                  ),

                  if (subtitle != null && subtitle.trim().isNotEmpty) ...[
                    SizedBox(height: 4.h),

                    CustomText(
                      text: subtitle,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.darkMutedForeground : AppColors.mutedForeground,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),

            Container(
              height: 45.h,
              width: 45.w,
              decoration: BoxDecoration(
                color: iconBackgroundColor ?? AppColors.primary.withOpacity(0.18),
                borderRadius: BorderRadius.circular(17.r),
              ),
              child: Icon(
                icon,
                size: 27.sp,
                color: iconColor ?? AppColors.primaryLight,
              ),
            ),
          ],
        ),
      ),
    );
  }


  static Widget buildSectionTitle(String title, {required BuildContext context}) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: CustomText(
        text: title,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        color: isDark
            ? AppColors.darkMutedForeground
            : AppColors.mutedForeground,
      ),
    );
  }

  static Widget buildMenuItem({
    required BuildContext context,
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    bool isSelected = false,
  }) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color normalTextColor = isDark ? AppColors.darkForeground : AppColors.foreground;
    final Color normalIconColor = isDark ? AppColors.darkForeground : AppColors.foreground;
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18.r),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18.r),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 24.sp,
                  color: isSelected
                      ? AppColors.darkForeground
                      : normalIconColor.withOpacity(0.95),
                ),

                SizedBox(width: 18.w),
                Expanded(
                  child: CustomText(
                    text: title,
                    fontSize: 17,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? AppColors.darkForeground
                        : normalTextColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget buildThemeButton(BuildContext context) {
    return Consumer<ThemeController>(
      builder: (context, themeController, child) {
        final bool isDark = themeController.isDark;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: GestureDetector(
            onTap: () {
              themeController.toggleTheme();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 52.h,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.primary.withOpacity(0.12)
                    : AppColors.muted,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: isDark
                      ? AppColors.primaryLight.withOpacity(0.12)
                      : AppColors.border,
                ),
              ),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 34.h,
                    width: 34.w,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.primary : AppColors.card,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      isDark ? Iconsax.moon : Iconsax.sun_1,
                      size: 18.sp,
                      color: isDark
                          ? AppColors.darkForeground
                          : AppColors.primaryDark,
                    ),
                  ),

                  SizedBox(width: 12.w),

                  Expanded(
                    child: CustomText(
                      text: isDark ? 'Dark Mode' : 'Light Mode',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.darkForeground
                          : AppColors.foreground,
                    ),
                  ),

                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 26.h,
                    width: 46.w,
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.primary : AppColors.border,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: AnimatedAlign(
                      duration: const Duration(milliseconds: 250),
                      alignment: isDark
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        height: 20.h,
                        width: 20.w,
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkForeground
                              : AppColors.primaryDark,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static Widget buildUploadButton({required String label,
    required IconData icon, required Color backgroundColor, required Color textColor,
    required Color borderColor, required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 17.sp, color: textColor),

              SizedBox(width: 7.w),

              CustomText(
                text: label,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ],
          ),
        ),
      ),
    );}


  static Widget buildInvoiceInfo({
    required BuildContext context,
    required String label,
    required String value,
    required bool isDark,
    Widget? valueWidget,
    FontWeight valueFontWeight = FontWeight.w600,
  }) {
    final Color cardColor = isDark ? AppColors.darkSecondary.withOpacity(0.35) : AppColors.muted;
    final Color labelColor = isDark ? AppColors.darkMutedForeground : AppColors.mutedForeground;
    final Color valueColor = isDark ? AppColors.darkForeground : AppColors.foreground;
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: 72.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isDark ? AppColors.primaryLight.withOpacity(0.10) : AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomText(
            text: label,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: labelColor,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 6.h),

          valueWidget ??
              CustomText(
                text: value,
                fontSize: 13.5,
                fontWeight: valueFontWeight,
                color: valueColor,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
        ],
      ),
    );
  }

  static Widget buildTypeBadge({
    required String text,
    required bool isDark,
  }) {return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 10.w,
          vertical: 5.h,
        ),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.primary.withOpacity(0.14)
              : AppColors.secondary,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.primaryLight.withOpacity(0.20),
          ),
        ),
        child: CustomText(
          text: text,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: isDark
              ? AppColors.darkForeground
              : AppColors.primaryDark,
        ),
      ),
    );}

  static Widget buildStatusBadge({required String text, required bool isDark}) {return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 10.w,
          vertical: 5.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.success.withOpacity(0.14),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.successLight.withOpacity(0.35),
          ),
        ),
        child: CustomText(
          text: text,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: isDark
              ? AppColors.successLight
              : AppColors.success,
        ),
      ),
    );}

  static Widget buildLedgerValue({required String title, required String value, required bool isDark, Color? valueColor, bool alignEnd = false}) {return Column(
    crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
    children: [
      CustomText(
        text: title,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: isDark
            ? AppColors.darkMutedForeground
            : AppColors.mutedForeground,
      ),

      SizedBox(height: 3.h),

      CustomText(
        text: value,
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: valueColor ??
            (isDark
                ? AppColors.darkForeground
                : AppColors.foreground),
      ),
    ],
  );
  }



}
