import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RazorpayScreen extends StatefulWidget {
  const RazorpayScreen({super.key});

  // ============================================================
  // OPEN BOTTOM SHEET
  // ============================================================

  static void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const RazorpayScreen();
      },
    );
  }

  @override
  State<RazorpayScreen> createState() => _RazorpayScreenState();
}

class _RazorpayScreenState extends State<RazorpayScreen> {
  bool autoMarkInvoicePaid = true;

  bool obscureKeySecret = true;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.background,

        borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
      ),

      child: SafeArea(
        top: false,

        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 22.h),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ==================================================
              // TOP HANDLE
              // ==================================================
              Center(
                child: Container(
                  width: 42.w,
                  height: 4.h,

                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkMutedForeground
                        : AppColors.mutedForeground,

                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),

              SizedBox(height: 18.h),

              // ==================================================
              // TITLE
              // ==================================================
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Razorpay",
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.darkForeground
                            : AppColors.foreground,
                      ),
                    ),
                  ),

                  InkWell(
                    borderRadius: BorderRadius.circular(20.r),

                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Container(
                      width: 34.w,
                      height: 34.w,

                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkCard : AppColors.card,
                        shape: BoxShape.circle,
                      ),

                      child: Icon(
                        Icons.close_rounded,
                        size: 19.sp,
                        color: isDark
                            ? AppColors.darkForeground
                            : AppColors.foreground,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              // ==================================================
              // KEY ID
              // ==================================================
              CustomTextField(hint: "rzp_live_...", label: "Key ID"),

              SizedBox(height: 14.h),

              // ==================================================
              // KEY SECRET
              // ==================================================
              _keySecretField(isDark),

              SizedBox(height: 16.h),

              // ==================================================
              // AUTO MARK INVOICE AS PAID
              // ==================================================
              Container(
                width: double.infinity,

                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),

                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.card,

                  borderRadius: BorderRadius.circular(14.r),

                  border: Border.all(
                    color: isDark
                        ? AppColors.darkMutedForeground
                        : AppColors.mutedForeground,
                    width: 0.8,
                  ),
                ),

                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Auto mark invoice as paid",
                            style: TextStyle(
                              fontSize: 13.5.sp,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                            ),
                          ),

                          SizedBox(height: 3.h),

                          Text(
                            "On successful webhook",
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: isDark
                                  ? AppColors.darkMutedForeground
                                  : AppColors.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Transform.scale(
                      scale: 0.85,

                      child: Switch(
                        value: autoMarkInvoicePaid,

                        activeColor: Colors.white,

                        activeTrackColor: AppColors.primaryDark,

                        onChanged: (value) {
                          setState(() {
                            autoMarkInvoicePaid = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 22.h),

              // ==================================================
              // SAVE BUTTON
              // ==================================================
              Align(
                alignment: Alignment.centerRight,

                child: InkWell(
                  borderRadius: BorderRadius.circular(14.r),

                  onTap: () {
                    _saveRazorpay();
                  },

                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 22.w,
                      vertical: 12.h,
                    ),

                    decoration: BoxDecoration(
                      color: AppColors.primaryDark,

                      borderRadius: BorderRadius.circular(14.r),
                    ),

                    child: Text(
                      "Save Razorpay",
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.darkForeground
                            : AppColors.foreground,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // KEY SECRET FIELD
  // ============================================================

  Widget _keySecretField(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          "Key Secret",
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.darkForeground : AppColors.foreground,
          ),
        ),

        SizedBox(height: 6.h),

        Container(
          height: 52.h,
          width: double.infinity,

          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.card,

            borderRadius: BorderRadius.circular(14.r),

            border: Border.all(
              color: isDark
                  ? AppColors.darkMutedForeground
                  : AppColors.mutedForeground,
              width: 0.8,
            ),
          ),

          child: TextField(
            obscureText: obscureKeySecret,

            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkForeground : AppColors.foreground,
            ),

            cursorColor: AppColors.primaryDark,

            decoration: InputDecoration(
              hintText: "••••••••",

              hintStyle: TextStyle(
                fontSize: 13.sp,
                color: isDark
                    ? AppColors.darkMutedForeground
                    : AppColors.mutedForeground,
              ),

              contentPadding: EdgeInsets.symmetric(horizontal: 14.w),

              border: InputBorder.none,

              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    obscureKeySecret = !obscureKeySecret;
                  });
                },

                icon: Icon(
                  obscureKeySecret
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,

                  size: 20.sp,

                  color: isDark
                      ? AppColors.darkMutedForeground
                      : AppColors.mutedForeground,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _saveRazorpay() {
    debugPrint(
      "Auto mark invoice as paid: "
      "$autoMarkInvoicePaid",
    );

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Razorpay settings saved successfully")),
    );
  }
}
