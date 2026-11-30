import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/company_view_model.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BankDetailsBottomSheet extends StatefulWidget {
  const BankDetailsBottomSheet({super.key});

  @override
  State<BankDetailsBottomSheet> createState() => _BankDetailsBottomSheetState();
}

class _BankDetailsBottomSheetState extends State<BankDetailsBottomSheet> {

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
    final bankVM = context.watch<CompanyViewModel>();
    return Container(
      height: MediaQuery.of(context).size.height * 0.60,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 10.h, bottom: 6.h),
              width: 42.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkMutedForeground
                    : AppColors.mutedForeground,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),

            CustomAppBar(title: "Bank Details"),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 30.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            hint: "",
                            label: "Account Holder Name",
                            controller: bankVM.bankHolderNameController,
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                              hint: "", label: "Bank Name",
                            controller: bankVM.bankNameController,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),

                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                              hint: "", label: "Branch",
                            controller: bankVM.branchNameController,
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            hint: "",
                            label: "Account Number",
                            controller: bankVM.accountNumberController,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),

                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                              hint: "", label: "IFSC",
                            controller: bankVM.ifscController,
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            hint: "", label: "UPI ID",
                            controller: bankVM.upiIdController,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 18.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 12.h,
                      ),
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
                                  "Print bank details on invoice",
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? AppColors.darkForeground
                                        : AppColors.foreground,
                                  ),
                                ),

                                SizedBox(height: 3.h),

                                Text(
                                  "Adds a bank block below the totals.",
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

                          SizedBox(width: 10.w),

                          Transform.scale(
                            scale: 0.85,
                            child: Switch(
                              value: bankVM.printBankDetails,
                              activeColor: Colors.white,
                              activeTrackColor: AppColors.primaryDark,
                              onChanged: (value) {
                                setState(() {
                                  bankVM.printBankDetails = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 22.h),
                    CustomButton(
                      text: bankVM.isLoading ? "Saving..." : "Save Bank",
                      onPressed: bankVM.isLoading ? null : () async {
                        final companyVM = context.read<CompanyViewModel>();
                        final success = await companyVM.bankDetailsApi(context);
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
          ],
        ),
      ),
    );
  }

}
