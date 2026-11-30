import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final IconData? leadingIcon;
  final IconData? actionIcon;
  final VoidCallback? onLeadingTap;
  final VoidCallback? onActionTap;
  final bool showBackButton;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leadingIcon = Iconsax.arrow_left,
    this.actionIcon,
    this.onLeadingTap,
    this.onActionTap,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color backgroundColor = isDark
        ? AppColors.darkBackground
        : AppColors.background;

    final Color textColor = isDark
        ? AppColors.darkForeground
        : AppColors.foreground;

    final Color buttonBackground = isDark
        ? AppColors.primary.withOpacity(0.10)
        : AppColors.secondary;

    final Color buttonBorder = isDark
        ? AppColors.primaryLight.withOpacity(0.10)
        : AppColors.border;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        16.w,
        MediaQuery.of(context).padding.top + 10.h,
        16.w,
        14.h,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? AppColors.primaryLight.withOpacity(0.08)
                : AppColors.border,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Back Button
          if (showBackButton) ...[
            InkWell(
              onTap: onLeadingTap ?? () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(12.r),
              child: Container(
                height: 42.h,
                width: 42.w,
                decoration: BoxDecoration(
                  color: buttonBackground,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: buttonBorder, width: 1),
                ),
                child: Icon(leadingIcon, size: 21.sp, color: textColor),
              ),
            ),

            SizedBox(width: 12.w),
          ],

          Expanded(
            child: CustomText(
              text: title,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: textColor,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // Action Button
          // if (actionIcon != null) ...[
          //   SizedBox(width: 10.w),
          //
          //   InkWell(
          //     onTap: onActionTap,
          //     borderRadius: BorderRadius.circular(12.r),
          //     child: Container(
          //       height: 42.h,
          //       width: 42.w,
          //       decoration: BoxDecoration(
          //         color: AppColors.primary.withOpacity(0.10),
          //         borderRadius: BorderRadius.circular(12.r),
          //         border: Border.all(
          //           color: AppColors.primaryLight.withOpacity(0.08),
          //         ),
          //       ),
          //       child: Icon(
          //         actionIcon,
          //         size: 20.sp,
          //         color: AppColors.primaryLight,
          //       ),
          //     ),
          //   ),
          // ],
        ],
      ),
    );
  }
}
