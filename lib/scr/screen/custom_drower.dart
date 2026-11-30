import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/helper/widget_helper.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/shared_preferences.dart';
import 'package:fattura_book_new_15_aug/scr/core/theme/helper_widget.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/company_view_model.dart';
import 'package:fattura_book_new_15_aug/scr/screen/customers_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/login_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/new_invoice_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/orders_dispatch_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/payment_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/this_months_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/vendor_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/whatapp_index_screen.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class CustomDrower extends StatefulWidget {
  const CustomDrower({super.key});

  @override
  State<CustomDrower> createState() => _CustomDrowerState();
}

class _CustomDrowerState extends State<CustomDrower> {
  @override
  Widget build(BuildContext context) {
    String selectedMenu = 'Dashboard';

    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color drawerBackground = isDark ? AppColors.darkBackground : AppColors.background;
    final Color drawerCard = isDark ? AppColors.darkCard : AppColors.card;
    final Color drawerText = isDark ? AppColors.darkForeground : AppColors.foreground;

    final Color drawerMutedText = isDark ? AppColors.darkMutedForeground : AppColors.mutedForeground;

    final Color drawerDivider = isDark ? AppColors.primaryLight.withOpacity(0.10) : AppColors.border.withOpacity(0.80);

    final Color closeButtonColor = isDark ? AppColors.primary.withOpacity(0.10) : AppColors.secondary;

    return Drawer(
      width: 320.w,
      elevation: 0,
      backgroundColor: drawerBackground,

      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              drawerBackground,
              isDark ? AppColors.darkSecondary : drawerCard,
              drawerBackground,
            ],
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 18.h),
            Consumer<CompanyViewModel>(
              builder: (context,profileVM,_){
                final getCompanyData=profileVM.companyDetails?.data;
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: getCompanyData?.companyName??"",
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: drawerText,
                          ),

                          SizedBox(height: 4.h),

                          CustomText(
                            text: 'GST No: ${getCompanyData?.gstin??""}',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: drawerMutedText,
                          ),

                          SizedBox(height: 2.h),

                          CustomText(
                            text: 'Email Id: ${getCompanyData?.companyEmail??""}',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: drawerMutedText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 8.w),

                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      borderRadius: BorderRadius.circular(12.r),
                      child: Container(
                        height: 38.h,
                        width: 38.w,
                        decoration: BoxDecoration(
                          color: closeButtonColor,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: isDark
                                ? AppColors.primaryLight.withOpacity(0.08)
                                : AppColors.border,
                          ),
                        ),
                        child: Icon(
                          Iconsax.close_circle,
                          color: drawerMutedText,
                          size: 22.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              );}
            ),

            SizedBox(height: 15.h),
            Divider(color: drawerDivider, thickness: 1, height: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetHelper.buildSectionTitle(
                      'Overview',
                      context: context,
                    ),
                    SizedBox(height: 8.h),

                    WidgetHelper.buildMenuItem(
                      context: context,
                      title: 'Dashboard',
                      icon: Iconsax.receipt_2,
                      onTap: () {
                        setState(() {
                          selectedMenu = 'Dashboard';
                        });
                        Navigator.pop(context);
                      },
                    ),

                    WidgetHelper.buildMenuItem(
                      context: context,
                      title: 'Invoices',
                      icon: Iconsax.receipt_2,
                      isSelected: selectedMenu == 'Invoices',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NewInvoiceScreen(),
                          ),
                        );
                      },
                    ),

                    WidgetHelper.buildMenuItem(
                      context: context,
                      title: 'Payments',
                      icon: Iconsax.wallet_2,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentScreen(),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 20.h),

                    Divider(color: drawerDivider, thickness: 1, height: 1),
                    SizedBox(height: 18.h),
                    WidgetHelper.buildSectionTitle('Masters', context: context),
                    SizedBox(height: 8.h),

                    WidgetHelper.buildMenuItem(
                      context: context,
                      title: 'Customers',
                      icon: Iconsax.profile_2user,
                      isSelected: selectedMenu == 'Customers',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CustomersScreen(),
                          ),
                        );
                      },
                    ),

                    WidgetHelper.buildMenuItem(
                      context: context,
                      title: 'Vendors',
                      icon: Iconsax.truck,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VendorScreen(),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 20.h),

                    Divider(color: drawerDivider, thickness: 1, height: 1),
                    SizedBox(height: 18.h),

                    WidgetHelper.buildSectionTitle(
                      'Automate',
                      context: context,
                    ),
                    SizedBox(height: 8.h),
                    //
                    // WidgetHelper.buildMenuItem(
                    //   context: context,
                    //   title: 'WhatsApp Inbox',
                    //   icon: Iconsax.message,
                    //   onTap: () {
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (context) => WhatappIndexScreen(),
                    //       ),
                    //     );
                    //   },
                    // ),

                    // WidgetHelper.buildMenuItem(
                    //   context: context,
                    //   title: 'Orders & Dispatch',
                    //   icon: Iconsax.box,
                    //   onTap: () {
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (context) => OrdersDispatchScreen(),
                    //       ),
                    //     );
                    //   },
                    // ),

                    WidgetHelper.buildMenuItem(
                      context: context,
                      title: 'Reminders',
                      icon: Iconsax.notification,
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),

                    WidgetHelper.buildMenuItem(
                      context: context,
                      title: 'Reports',
                      icon: Iconsax.chart_2,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ThisMonthsScreen(),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 12.h),

                    HelperWidget.buildThemeButton(context),

                    SizedBox(height: 20.h),
                    InkWell(
                      borderRadius: BorderRadius.circular(16.r),
                      onTap: () {
                        showDialog(
                          context: context,
                          barrierDismissible: true,
                          builder: (dialogContext) {
                            final isDark =
                                Theme.of(context).brightness == Brightness.dark;

                            return Dialog(
                              backgroundColor: Colors.transparent,
                              insetPadding: EdgeInsets.symmetric(
                                horizontal: 28.w,
                              ),
                              child: Container(
                                padding: EdgeInsets.all(22.w),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.darkCard
                                      : AppColors.card,
                                  borderRadius: BorderRadius.circular(24.r),
                                  border: Border.all(
                                    color: isDark
                                        ? AppColors.darkGreyDark.withOpacity(
                                            0.45,
                                          )
                                        : AppColors.border,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.blackWithOpacity(0.20),
                                      blurRadius: 30,
                                      offset: const Offset(0, 12),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Logout Icon
                                    Container(
                                      height: 64.h,
                                      width: 64.w,
                                      decoration: BoxDecoration(
                                        color: AppColors.error.withOpacity(
                                          0.10,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Iconsax.logout,
                                        color: AppColors.error,
                                        size: 30.sp,
                                      ),
                                    ),

                                    SizedBox(height: 18.h),

                                    // Title
                                    CustomText(
                                      text: "Logout?",
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? AppColors.darkForeground
                                          : AppColors.foreground,
                                      textAlign: TextAlign.center,
                                    ),

                                    SizedBox(height: 8.h),

                                    // Description
                                    CustomText(
                                      text:
                                          "Are you sure you want to logout from your account?",
                                      fontSize: 12.5.sp,
                                      color: isDark
                                          ? AppColors.darkMutedForeground
                                          : AppColors.mutedForeground,
                                      textAlign: TextAlign.center,
                                    ),

                                    SizedBox(height: 24.h),

                                    // Buttons
                                    Row(
                                      children: [
                                        // Cancel
                                        Expanded(
                                          child: SizedBox(
                                            height: 46.h,
                                            child: OutlinedButton(
                                              onPressed: () {
                                                Navigator.pop(dialogContext);
                                              },
                                              style: OutlinedButton.styleFrom(
                                                side: BorderSide(
                                                  color: isDark
                                                      ? AppColors.darkGreyDark
                                                      : AppColors.border,
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        14.r,
                                                      ),
                                                ),
                                              ),
                                              child: CustomText(
                                                text: "Cancel",
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: isDark
                                                    ? AppColors
                                                          .darkMutedForeground
                                                    : AppColors.mutedForeground,
                                              ),
                                            ),
                                          ),
                                        ),

                                        SizedBox(width: 12.w),

                                        // Logout
                                        Expanded(
                                          child: SizedBox(
                                            height: 46.h,
                                            child: ElevatedButton.icon(
                                              onPressed: () async {
                                                Navigator.pop(dialogContext);

                                                await SharedPreferencesHelper.removeToken();
                                                await SharedPreferencesHelper.removeRefreshToken();
                                                await SharedPreferencesHelper.removeUserId();

                                                if (!context.mounted) return;

                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        LoginScreen(),
                                                  ),
                                                );
                                              },
                                              icon: Icon(
                                                Iconsax.logout,
                                                size: 18.sp,
                                                color: AppColors.white,
                                              ),
                                              label: CustomText(
                                                text: "Logout",
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.white,
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    AppColors.error,
                                                foregroundColor:
                                                    AppColors.white,
                                                elevation: 0,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        14.r,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },

                      child: CustomCard(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 2.h,
                          ),
                          child: Row(
                            children: [
                              // Logout Icon
                              Container(
                                height: 40.h,
                                width: 40.w,
                                decoration: BoxDecoration(
                                  color: AppColors.error.withOpacity(0.10),
                                  borderRadius: BorderRadius.circular(13.r),
                                ),
                                child: Icon(
                                  Iconsax.logout,
                                  color: AppColors.error,
                                  size: 21.sp,
                                ),
                              ),

                              SizedBox(width: 13.w),

                              // Text
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: "Logout",
                                      fontSize: 14.5.sp,
                                      fontWeight: FontWeight.w600,
                                      color:
                                          Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? AppColors.darkForeground
                                          : AppColors.foreground,
                                    ),

                                    SizedBox(height: 3.h),

                                    CustomText(
                                      text: "Sign out from your account",
                                      fontSize: 11.sp,
                                      color:
                                          Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? AppColors.darkMutedForeground
                                          : AppColors.mutedForeground,
                                    ),
                                  ],
                                ),
                              ),

                              // Arrow
                              Container(
                                height: 28.h,
                                width: 28.w,
                                decoration: BoxDecoration(
                                  color: AppColors.error.withOpacity(0.08),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Iconsax.arrow_right_3,
                                  size: 17.sp,
                                  color: AppColors.error,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
