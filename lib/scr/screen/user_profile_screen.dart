import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/helper/profile_helper.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/company_view_model.dart';
import 'package:fattura_book_new_15_aug/scr/screen/auto_payment_reminders_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/bank_details_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/business_profile_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/email_sender_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/letterhead_signature_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/msme_authorised_signatory_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/razorpay_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/reminder_template_screen.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class UserProfileScreen extends StatefulWidget {
  final bool isBack;
  const UserProfileScreen({super.key,this.isBack=true});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool notificationEnabled = true;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CompanyViewModel>().getCompanyApi(context);
      print("---------->>");
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
             CustomAppBar(title: "Profile",showBackButton:widget.isBack),
            Consumer<CompanyViewModel>(
              builder: (context,companyVM,_){
                final getCompanyData=companyVM.companyDetails?.data;
              return Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 100.h),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : AppColors.card,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: isDark
                                ? AppColors.darkCard
                                : AppColors.card,
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            Container(
                              width: 70.w,
                              height: 70.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.primaryDark,
                                  width: 2,
                                ),
                              ),

                              child: Center(
                                child: CustomText(
                                  text: "MR",
                                  fontSize: 19,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? AppColors.darkForeground
                                      : AppColors.foreground,
                                ),
                              ),
                            ),

                            SizedBox(height: 12.h),


                            CustomText(
                              text: getCompanyData?.companyName??"",
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                            ),

                            SizedBox(height: 4.h),

                            CustomText(
                              text: getCompanyData?.companyEmail??"",
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                              maxLines: 1,
                              color: isDark
                                  ? AppColors.darkMutedForeground
                                  : AppColors.mutedForeground,
                            ),

                            SizedBox(height: 7.h),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 7.w,
                                  height: 7.w,

                                  decoration: BoxDecoration(
                                    color: AppColors.primaryDark,
                                    shape: BoxShape.circle,
                                  ),
                                ),

                                SizedBox(width: 5.w),

                                CustomText(
                                  text: "Active Account",
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryDark,
                                ),
                              ],
                            ),

                            SizedBox(height: 14.h),

                            Material(
                              color: Colors.transparent,

                              child: InkWell(
                                borderRadius: BorderRadius.circular(12.r),

                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                      const BusinessProfileScreen(),
                                    ),
                                  );
                                },

                                child: Container(
                                  width: double.infinity,
                                  height: 42.h,

                                  decoration: BoxDecoration(
                                    color: AppColors.primaryDark,
                                    borderRadius:
                                    BorderRadius.circular(12.r),
                                  ),

                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,

                                    children: [

                                      Icon(
                                        Icons.edit_outlined,
                                        color: isDark ? AppColors.darkCard : AppColors.card,
                                        size: 18.sp,
                                      ),

                                      SizedBox(width: 7.w),

                                      CustomText(
                                        text: "Edit Profile",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? AppColors.darkCard : AppColors.card,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 12.h),
                      ProfileHelper.settingRow(
                        isDark: isDark,
                        icon: Icons.lock_outline_rounded,
                        title: "Letterhead & signature",
                        subtitle: "Shown on generated invoice PDFs.",
                        iconColor: isDark ? AppColors.darkCard : AppColors.card,
                        trailing:  Icon(
                          Icons.chevron_right_rounded, size: 22),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LetterheadSignatureScreen(),
                            ),
                          );
                        },
                      ),
                      Divider(),
                      SizedBox(height: 12.h),
                      ProfileHelper.settingRow(
                        isDark: isDark,
                        icon: Icons.lock_outline_rounded,
                        title: "Bank Details",
                        iconColor: isDark ? AppColors.darkCard : AppColors.card,
                        subtitle:
                        "Optional — printed in the payment section of the invoice.",
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          size: 22,
                        ),
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) {
                              return const BankDetailsBottomSheet();
                            },
                          );
                        },
                      ),
                      Divider(),
                      SizedBox(height: 12.h),

                      ProfileHelper.settingRow(
                        isDark: isDark,
                        icon: Icons.lock_outline_rounded,
                        title: "MSME & authorised signatory",
                        subtitle:
                        "Adds MSME declaration and signatory block to invoices.",
                        iconColor: isDark ? AppColors.darkCard : AppColors.card,
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          size: 22,
                        ),
                        onTap: () {
                          MsmeAuthorisedSignatoryScreen.showBottomSheet(
                            context,
                          );
                        },
                      ),
                      Divider(),

                      SizedBox(height: 8.h),
                      ProfileHelper.settingRow(
                        isDark: isDark,
                        icon: Icons.lock_outline_rounded,
                        title: "Auto payment reminders",
                        iconColor: isDark ? AppColors.darkCard : AppColors.card,
                        subtitle: "Sends overdue customer reminders at your selected interval.",
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          size: 22,
                        ),
                        onTap: () {
                          AutoPaymentRemindersScreen.showBottomSheet(
                            context,
                          );
                        },
                      ),
                      Divider(),

                      SizedBox(height: 8.h),

                      ProfileHelper.settingRow(
                        isDark: isDark,
                        icon: Icons.lock_outline_rounded,
                        title: "Email sender (Resend)",
                        subtitle:
                        "Reminders are sent from this address. Must be on a domain you verified in Resend.",
                        iconColor: isDark ? AppColors.darkCard : AppColors.card,
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          size: 22,
                        ),
                        onTap: () {
                          EmailSenderScreen.showBottomSheet(
                            context,
                          );
                        },
                      ),
                      Divider(),
                      SizedBox(height: 8.h),
                      ProfileHelper.settingRow(
                        isDark: isDark,
                        icon: Icons.lock_outline_rounded,
                        title: "Reminder templates",
                        subtitle: "Reusable subject + body with placeholders. Pick one when sending a reminder.",
                        iconColor: isDark ? AppColors.darkCard : AppColors.card,
                        trailing:  Icon(
                            Icons.chevron_right_rounded, size: 22),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReminderTemplateScreen(),
                            ),
                          );
                        },
                      ),
                      Divider(),
                      SizedBox(height: 8.h),
                      ProfileHelper.settingRow(
                        isDark: isDark,
                        icon: Icons.lock_outline_rounded,
                        title: "Razorpay",
                        subtitle: "Generate secure payment links.",
                        iconColor: isDark ? AppColors.darkCard : AppColors.card,
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          size: 22,
                        ),
                        onTap: () {
                          RazorpayScreen.showBottomSheet(
                            context,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );}
            ),
          ],
        ),
      ),
    );
  }

}