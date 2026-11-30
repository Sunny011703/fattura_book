import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:toastification/toastification.dart';

class CustomToast {
  CustomToast._();

  static void success({
    required BuildContext context,
    required String title,
    String? description,
  }) {
    _show(
      context: context,
      title: title,
      description: description,
      type: ToastificationType.success,
      icon: Iconsax.tick_circle,
      color: AppColors.success,
    );
  }

  static void error({
    required BuildContext context,
    required String title,
    String? description,
  }) {
    _show(
      context: context,
      title: title,
      description: description,
      type: ToastificationType.error,
      icon: Iconsax.close_circle,
      color: AppColors.error,
    );
  }

  static void warning({
    required BuildContext context,
    required String title,
    String? description,
  }) {
    _show(
      context: context,
      title: title,
      description: description,
      type: ToastificationType.warning,
      icon: Iconsax.warning_2,
      color: Colors.orange,
    );
  }

  static void info({
    required BuildContext context,
    required String title,
    String? description,
  }) {
    _show(
      context: context,
      title: title,
      description: description,
      type: ToastificationType.info,
      icon: Iconsax.info_circle,
      color: Colors.blue,
    );
  }

  static void _show({
    required BuildContext context,
    required String title,
    required ToastificationType type, required IconData icon,
    required Color color, String? description}) {
    toastification.show(
      context: context,
      type: type,
      style: ToastificationStyle.flatColored,
      alignment: Alignment.topRight,
      margin: EdgeInsets.only(top: 12.h, right: 12.w, left: 12.w),
      borderRadius: BorderRadius.circular(15.r),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      foregroundColor: color,
      autoCloseDuration: const Duration(seconds: 3),
      icon: Container(
        height: 36.h,
        width: 36.w,
        decoration: BoxDecoration(
          color: color.withOpacity(0.10),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: color.withOpacity(0.15),
            width: 1,
          ),
        ),
        child: Center(
          child: Icon(
            icon,
            size: 19.sp,
            color: color,
          ),
        ),
      ),
      title: CustomText(
        text: title,
        fontSize: 12.5.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.foreground,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),

      description: description == null || description.trim().isEmpty
          ? null
          : CustomText(
        text: description,
        fontSize: 10.5.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.mutedForeground,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),

      showProgressBar: true,
      closeButton: ToastCloseButton(
        showType: CloseButtonShowType.always,
        buttonBuilder: (context, onClose) {
          return GestureDetector(
            onTap: onClose,
            child: Container(
              height: 23.h,
              width: 23.w,
              decoration: BoxDecoration(
                color: AppColors.muted.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Iconsax.close_square,
                size: 13.sp,
                color: AppColors.mutedForeground,
              ),
            ),
          );
        },
      ),
    );
  }
}