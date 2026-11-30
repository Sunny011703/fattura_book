import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AutoPaymentRemindersScreen extends StatefulWidget {
  const AutoPaymentRemindersScreen({super.key});

  static void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const AutoPaymentRemindersScreen();
      },
    );
  }

  @override
  State<AutoPaymentRemindersScreen> createState() =>
      _AutoPaymentRemindersScreenState();
}

class _AutoPaymentRemindersScreenState
    extends State<AutoPaymentRemindersScreen> {
  bool automaticReminders = false;

  TimeOfDay preferredSendTime = const TimeOfDay(hour: 9, minute: 0);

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

          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 20.h),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ====================================================
              // TOP HANDLE
              // ====================================================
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
                      "Auto payment reminders",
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
                        color: isDark ? AppColors.darkForeground : AppColors.foreground,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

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
                            "Enable automatic reminders",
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
                            "Only customer invoices with unpaid overdue balances are included.",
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
                        value: automaticReminders,

                        activeColor: Colors.white,

                        activeTrackColor: AppColors.primaryDark,

                        onChanged: (value) {
                          setState(() {
                            automaticReminders = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Expanded(
                    child: CustomTextField(
                      hint: "",
                      label: "Repeat Every Days",
                    ),
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: CustomTextField(
                      hint: "",
                      label: "Start After Days Overdue",
                    ),
                  ),
                ],
              ),

              SizedBox(height: 14.h),
              _timeField(isDark: isDark),

              SizedBox(height: 16.h),
              Container(
                width: double.infinity,

                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),

                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.card,

                  borderRadius: BorderRadius.circular(14.r),
                ),

                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        automaticReminders
                            ? "Automation is on"
                            : "Automation is off",

                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkMutedForeground
                              : AppColors.mutedForeground,
                        ),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Flexible(
                      child: Text(
                        "Runs daily and sends only invoices due for follow-up.",

                        textAlign: TextAlign.right,

                        style: TextStyle(
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? AppColors.darkMutedForeground
                              : AppColors.mutedForeground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),
              Align(
                alignment: Alignment.centerRight,

                child: InkWell(
                  borderRadius: BorderRadius.circular(14.r),

                  onTap: () {
                    _saveAutomation();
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
                      "Save Automation",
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


  Widget _timeField({required bool isDark}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          "Preferred Send Time (IST)",
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.darkForeground : AppColors.foreground,
          ),
        ),

        SizedBox(height: 6.h),

        InkWell(
          borderRadius: BorderRadius.circular(14.r),

          onTap: () {
            _selectTime();
          },

          child: Container(
            width: double.infinity,

            height: 50.h,

            padding: EdgeInsets.symmetric(horizontal: 14.w),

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
                  child: Text(
                    preferredSendTime.format(context),

                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.darkForeground
                          : AppColors.foreground,
                    ),
                  ),
                ),

                Icon(
                  Icons.access_time_rounded,
                  size: 21.sp,
                  color: isDark
                      ? AppColors.darkForeground
                      : AppColors.foreground,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectTime() async {
    final TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: preferredSendTime,
      helpText: "Select preferred send time",
    );

    if (selectedTime == null) {
      return;
    }

    if (!mounted) {
      return;
    }

    setState(() {
      preferredSendTime = selectedTime;
    });
  }

  void _saveAutomation() {
    debugPrint("Automatic Reminders: $automaticReminders");

    debugPrint(
      "Preferred Time: "
      "${preferredSendTime.format(context)}",
    );

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Automation settings saved successfully")),
    );
  }
}
