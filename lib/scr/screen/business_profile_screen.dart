import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/company_view_model.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BusinessProfileScreen extends StatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  State<BusinessProfileScreen> createState() => _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends State<BusinessProfileScreen> {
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

    final companyVM = context.watch<CompanyViewModel>();

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            CustomAppBar(title: "Business Profile"),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 100.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.businessNameController,
                            hint: "",
                            label: "Business Name",
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.legalNameController,
                            hint: "",
                            label: "Legal Name",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.proprietorNameController,
                            hint: "",
                            label: "Proprietor / Partner / Director",
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            controller:
                                companyVM.businessConstitutionController,
                            hint: "",
                            label: "Business Constitution",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),

                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.panController,
                            hint: "",
                            label: "PAN",
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.gstinController,
                            hint: "",
                            label: "GSTIN *",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),

                    Container(
                      width: double.infinity,

                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 8.h,
                      ),

                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkCard : AppColors.card,

                        borderRadius: BorderRadius.circular(14.r),

                        border: Border.all(
                          color: isDark
                              ? AppColors.darkMutedForeground
                              : AppColors.mutedForeground,
                        ),
                      ),

                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  "GST Registered",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? AppColors.darkForeground
                                        : AppColors.foreground,
                                  ),
                                ),

                                SizedBox(height: 2.h),

                                Text(
                                  "Toggles GST invoicing.",
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    color: isDark
                                        ? AppColors.darkMutedForeground
                                        : AppColors.mutedForeground,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Switch(
                            value: companyVM.gstRegistered,

                            activeColor: Colors.white,

                            activeTrackColor: AppColors.primaryDark,

                            onChanged: (value) {
                              // companyVM.setGstRegistered(value);
                            },
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 14.h),

                    CustomTextField(
                      controller: companyVM.companyAddressController,
                      hint: "",
                      label: "Registered Address",
                    ),

                    SizedBox(height: 14.h),

                    // =================================================
                    // CITY + STATE
                    // =================================================
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.cityController,
                            hint: "",
                            label: "City",
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.stateController,
                            hint: "",
                            label: "State",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.stateCodeController,
                            hint: "",
                            label: "State Code",
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.pinCodeController,
                            hint: "",
                            label: "PIN Code",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.companyPhoneController,
                            hint: "",
                            label: "Mobile",
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.companyEmailController,
                            hint: "",
                            label: "Public Email",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),

                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.websiteController,
                            hint: "",
                            label: "Website",
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomTextField(
                            controller: companyVM.paymentLinkController,
                            hint: "",
                            label: "Payment Link (Razorpay Etc.)",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 22.h),

                    CustomButton(
                      text: companyVM.isLoading ? "Saving..." : "Save Profile",
                      onPressed: companyVM.isLoading ? null : () async {
                        final companyVM = context.read<CompanyViewModel>();
                        final success = await companyVM.companyInvoice(context);
                        if (!context.mounted) return;
                        if (success) {
                          await companyVM.getCompanyApi(context);
                          if (!context.mounted) return;
                          Navigator.pop(context);
                        }
                      },
                    ),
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
