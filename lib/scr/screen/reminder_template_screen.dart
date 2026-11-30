import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/email_template_viewModel.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ReminderTemplateScreen extends StatefulWidget {
  const ReminderTemplateScreen({super.key});

  // ============================================================
  // OPEN BOTTOM SHEET
  // ============================================================
  static void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (bottomSheetContext) {
        return const ReminderTemplateScreen();
      },
    );
  }

  @override
  State<ReminderTemplateScreen> createState() => _ReminderTemplateScreenState();
}

class _ReminderTemplateScreenState extends State<ReminderTemplateScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<EmailTemplateViewModel>().getEmailTemplates(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final EmailTemplateViewModel templateVM = context
        .watch<EmailTemplateViewModel>();

    return AnimatedPadding(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),

      // IMPORTANT:
      // Material added here because InkWell needs Material ancestor.
      child: Material(
        color: Colors.transparent,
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
              padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 30.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Reminder Templates",
                          style: TextStyle(
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.darkForeground
                                : AppColors.foreground,
                          ),
                        ),
                      ),

                      // CLOSE BUTTON
                      InkWell(
                        borderRadius: BorderRadius.circular(20.r),
                        onTap: () {
                          FocusScope.of(context).unfocus();

                          Navigator.of(context).pop();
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

                  Text(
                    "Available Variables",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? AppColors.darkForeground
                          : AppColors.foreground,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: [
                      _variableChip("{{CustomerName}}", isDark),
                      _variableChip("{{CompanyName}}", isDark),
                      _variableChip("{{CompanyPhone}}", isDark),
                      _variableChip("{{CompanyEmail}}", isDark),
                      _variableChip("{{OutstandingAmount}}", isDark),
                      _variableChip("{{InvoiceNo}}", isDark),
                      _variableChip("{{InvoiceDate}}", isDark),
                      _variableChip("{{DueDate}}", isDark),
                      _variableChip("{{PaymentLink}}", isDark),
                      _variableChip("{{PaymentLinkBlock}}", isDark),
                      _variableChip("{{InvoiceTable}}", isDark),
                    ],
                  ),

                  SizedBox(height: 18.h),

                  Divider(
                    height: 1,
                    thickness: 1,
                    color: isDark ? AppColors.darkCard : AppColors.card,
                  ),

                  SizedBox(height: 20.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(14.w, 18.h, 14.w, 18.h),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : AppColors.background,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isDark
                            ? AppColors.darkMutedForeground
                            : AppColors.mutedForeground,
                        width: 0.8,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: CustomTextField(
                                hint: "Gentle first reminder",
                                label: "Name",
                                controller: templateVM.nameController,
                              ),
                            ),

                            SizedBox(width: 14.w),

                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Transform.scale(
                                  scale: 0.8,
                                  child: Switch(
                                    value: templateVM.isDefault,
                                    activeColor: Colors.white,
                                    activeTrackColor: AppColors.primaryDark,
                                    onChanged: templateVM.isLoading
                                        ? null
                                        : (value) {
                                            templateVM.setDefault(value);
                                          },
                                  ),
                                ),

                                Text(
                                  "Use As Default",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? AppColors.darkForeground
                                        : AppColors.foreground,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        SizedBox(height: 18.h),

                        CustomTextField(
                          hint: "Payment reminder from {{CompanyName}}",
                          label: "Subject",
                          controller: templateVM.subjectController,
                        ),

                        SizedBox(height: 18.h),
                        Text(
                          "Body",
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.darkForeground
                                : AppColors.foreground,
                          ),
                        ),

                        SizedBox(height: 6.h),

                        // =========================================
                        // BODY TEXT FIELD
                        // =========================================
                        Container(
                          width: double.infinity,
                          constraints: BoxConstraints(minHeight: 300.h),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkBackground
                                : AppColors.background,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: isDark
                                  ? AppColors.darkMutedForeground
                                  : AppColors.mutedForeground,
                              width: 0.8,
                            ),
                          ),
                          child: TextField(
                            controller: templateVM.bodyController,
                            maxLines: 12,
                            minLines: 10,
                            keyboardType: TextInputType.multiline,
                            textInputAction: TextInputAction.newline,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              color: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                            ),
                            cursorColor: AppColors.primaryDark,
                            decoration: InputDecoration(
                              hintText: "Write your reminder message...",
                              hintStyle: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                color: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: EdgeInsets.all(14.w),
                            ),
                          ),
                        ),

                        SizedBox(height: 18.h),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              borderRadius: BorderRadius.circular(14.r),
                              onTap: templateVM.isLoading
                                  ? null
                                  : () {
                                      FocusScope.of(context).unfocus();

                                      Navigator.of(context).pop();
                                    },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.w,
                                  vertical: 12.h,
                                ),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.darkBackground
                                      : AppColors.background,
                                  borderRadius: BorderRadius.circular(14.r),
                                  border: Border.all(
                                    color: isDark
                                        ? AppColors.darkMutedForeground
                                        : AppColors.mutedForeground,
                                    width: 0.8,
                                  ),
                                ),
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? AppColors.darkForeground
                                        : AppColors.foreground,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(width: 10.w),

                            // =====================================
                            // SAVE
                            // =====================================
                            InkWell(
                              borderRadius: BorderRadius.circular(14.r),
                              onTap: templateVM.isLoading
                                  ? null
                                  : () async {
                                      FocusScope.of(context).unfocus();

                                      final bool success = await context
                                          .read<EmailTemplateViewModel>()
                                          .createEmailTemplate(context);

                                      if (!context.mounted) {
                                        return;
                                      }

                                      if (success) {
                                        Navigator.of(context).pop();
                                      }
                                    },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.w,
                                  vertical: 12.h,
                                ),
                                decoration: BoxDecoration(
                                  color: templateVM.isLoading
                                      ? AppColors.mutedForeground
                                      : AppColors.primaryDark,
                                  borderRadius: BorderRadius.circular(14.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (templateVM.isLoading)
                                      SizedBox(
                                        width: 14.w,
                                        height: 14.w,
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                Colors.white,
                                              ),
                                        ),
                                      ),

                                    if (templateVM.isLoading)
                                      SizedBox(width: 7.w),

                                    Text(
                                      templateVM.isLoading
                                          ? "Saving..."
                                          : "Save Template",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _variableChip(String text, bool isDark) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.card,
        borderRadius: BorderRadius.circular(7.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10.5.sp,
          fontWeight: FontWeight.w600,
          color: isDark
              ? AppColors.darkMutedForeground
              : AppColors.mutedForeground,
        ),
      ),
    );
  }
}
