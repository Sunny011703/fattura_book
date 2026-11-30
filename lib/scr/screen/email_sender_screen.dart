import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/company_view_model.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class EmailSenderScreen extends StatefulWidget {
  const EmailSenderScreen({super.key});

  static void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const EmailSenderScreen();
      },
    );
  }

  @override
  State<EmailSenderScreen> createState() => _EmailSenderScreenState();
}

class _EmailSenderScreenState extends State<EmailSenderScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<CompanyViewModel>().getCompanyApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final emailVM = context.watch<CompanyViewModel>();

    return AnimatedPadding(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkBackground : AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 30.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ======================================================
                // DRAG HANDLE
                // ======================================================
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

                // ======================================================
                // HEADER
                // ======================================================
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Email Sender (Resend)",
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
                        FocusScope.of(context).unfocus();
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

                // ======================================================
                // SENDER NAME
                // ======================================================
                CustomTextField(
                  hint: "",
                  label: "Sender Name",
                  controller: emailVM.senderNameController,
                ),

                SizedBox(height: 14.h),
                CustomTextField(
                  hint: "billing@yourdomain.com",
                  label: "From Address",
                  controller: emailVM.fromAddressController,
                ),

                SizedBox(height: 22.h),
                CustomButton(
                  text: emailVM.isLoading ? "Saving..." : "Send email",
                  onPressed: emailVM.isLoading
                      ? null
                      : () async {
                          FocusScope.of(context).unfocus();

                          final companyVM = context.read<CompanyViewModel>();

                          final success = await companyVM.senderEmailApi(
                            context,
                          );

                          if (!context.mounted) return;

                          if (success) {
                            await companyVM.getCompanyApi(context);

                            if (!context.mounted) return;

                            Navigator.pop(context);
                          }
                        },
                ),

                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
