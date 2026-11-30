import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart'
    show AppColors;
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileHelper {
  static Widget sectionCard({
    required bool isDark,
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 8.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.primaryDark,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: isDark ? AppColors.darkCard : AppColors.card),
      ),
      child: Column(
        children: [
          Row(
            children: [
              sectionIcon(isDark: isDark, icon: icon),

              SizedBox(width: 10.w),

              CustomText(
                text: title,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.darkForeground : AppColors.foreground,
              ),
            ],
          ),

          SizedBox(height: 7.h),

          ...children,
        ],
      ),
    );
  }

  static Widget sectionIcon({required bool isDark, required IconData icon}) {
    return Container(
      width: 38.w,
      height: 38.w,
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Icon(
        icon,
        size: 19.sp,
        color: isDark ? AppColors.darkForeground : AppColors.foreground,
      ),
    );
  }

  static Widget infoRow({
    required bool isDark,
    required IconData icon,
    required String title,
    required String value,
    Color? iconColor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 7.h),
      child: Row(
        children: [
          smallIcon(
            isDark: isDark,
            icon: icon,
            color: iconColor ??
                (isDark
                    ? AppColors.darkForeground
                    : AppColors.foreground),
          ),

          SizedBox(width: 10.w),

          Expanded(
            child: CustomText(
              text: title,
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? AppColors.darkMutedForeground
                  : AppColors.mutedForeground,
            ),
          ),

          Flexible(
            child: CustomText(
              text: value,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              maxLines: 1,
              textAlign: TextAlign.right,
              color: isDark
                  ? AppColors.darkForeground
                  : AppColors.foreground,
            ),
          ),
        ],
      ),
    );
  }

  static Widget settingRow({
    required bool isDark,
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,

    // Custom colors
    Color? iconColor,
    Color? titleColor,
    Color? subtitleColor,
    Color? trailingColor,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 7.h),
          child: Row(
            children: [
              smallIcon(
                isDark: isDark,
                icon: icon,
                color: iconColor ??
                    (isDark
                        ? AppColors.darkForeground
                        : AppColors.foreground),
              ),

              SizedBox(width: 10.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: title,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: titleColor ??
                          (isDark
                              ? AppColors.darkForeground
                              : AppColors.foreground),
                    ),

                    SizedBox(height: 2.h),

                    CustomText(
                      text: subtitle,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                      color: subtitleColor ??
                          (isDark
                              ? AppColors.darkMutedForeground
                              : AppColors.mutedForeground),
                    ),
                  ],
                ),
              ),

              trailingColor != null
                  ? IconTheme(
                data: IconThemeData(color: trailingColor),
                child: trailing,
              )
                  : trailing,
            ],
          ),
        ),
      ),
    );
  }

  static Widget smallIcon({
    required bool isDark,
    required IconData icon,
    required Color color,
    Color? backgroundColor,
  }) {
    return Container(
      width: 36.w,
      height: 36.w,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.primaryDark,
        borderRadius: BorderRadius.circular(11.r),
      ),
      child: Icon(
        icon,
        size: 18.sp,
        color: color,
      ),
    );
  }

  static Widget divider(bool isDark) {
    return Padding(
      padding: EdgeInsets.only(left: 46.w),
      child: Divider(
        height: 1,
        thickness: 0.6,
        color: isDark ? AppColors.darkBackground : AppColors.card,
      ),
    );
  }

  static Widget logoutButton(bool isDark) {
    return InkWell(
      borderRadius: BorderRadius.circular(14.r),
      onTap: () {
        // showLogoutDialog(isDark);
      },
      child: Container(
        width: double.infinity,
        height: 46.h,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.primaryDark,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isDark ? AppColors.darkCard : AppColors.card,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.logout_rounded,
              size: 18.sp,
              color: isDark ? AppColors.darkForeground : AppColors.foreground,
            ),

            SizedBox(width: 7.w),

            CustomText(
              text: "Logout",
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.darkForeground : AppColors.foreground,
            ),
          ],
        ),
      ),
    );
  }
}
