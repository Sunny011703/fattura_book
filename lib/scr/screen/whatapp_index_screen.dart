import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/what_app_massage.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class WhatappIndexScreen extends StatefulWidget {
  const WhatappIndexScreen({super.key});

  @override
  State<WhatappIndexScreen> createState() => _WhatappIndexScreenState();
}

class _WhatappIndexScreenState extends State<WhatappIndexScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WhatAppMassage>().getWhatAppMassageApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        children: [
          CustomAppBar(title: 'WhatsApp Inbox'),

          Consumer<WhatAppMassage>(
            builder: (context,whatAppVM,_){
              final getWhatAppMassgae = whatAppVM.getWhatAppMassage?.data ?? [];
            return Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Invoices and orders received on WhatsApp land here for your approval before they are posted.",
                      color: isDark
                          ? AppColors.darkMutedForeground
                          : AppColors.grey,
                      fontWeight: FontWeight.w500,
                    ),

                    SizedBox(height: 10.h),
                    CustomCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: "Awaiting Approval",
                                      fontSize: 16.sp,
                                      color: isDark
                                          ? AppColors.darkForeground
                                          : AppColors.foreground,
                                      fontWeight: FontWeight.w700,
                                    ),

                                    SizedBox(height: 3.h),

                                    CustomText(
                                      text: "0 Messages Need Review",
                                      fontSize: 11.sp,
                                      color: isDark
                                          ? AppColors.darkMutedForeground
                                          : AppColors.mutedForeground,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(width: 8.w),

                              GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) {
                                      return Container(
                                        width: double.infinity,
                                        constraints: BoxConstraints(
                                          maxHeight: MediaQuery.of(context).size.height *0.92,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.darkBackground
                                              : AppColors.background,
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(24.r),
                                            topRight: Radius.circular(24.r),
                                          ),
                                        ),
                                        child: SingleChildScrollView(
                                          padding: EdgeInsets.fromLTRB(
                                            20.w,
                                            18.h,
                                            20.w,
                                            20.h,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        CustomText(
                                                          text: "Simulate WhatsApp Message",
                                                          fontSize: 18.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: isDark
                                                              ? AppColors.darkForeground
                                                              : AppColors.foreground,
                                                        ),

                                                        SizedBox(height: 6.h),

                                                        CustomText(
                                                          text:
                                                              "Paste a message and attach the invoice or order copy exactly as a party would send it.",
                                                          fontSize: 12.sp,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkMutedForeground
                                                              : AppColors
                                                                    .mutedForeground,
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  SizedBox(width: 10.w),

                                                  InkWell(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20.r,
                                                        ),
                                                    child: Padding(
                                                      padding: EdgeInsets.all(
                                                        4.w,
                                                      ),
                                                      child: Icon(
                                                        Icons.close,
                                                        size: 25.sp,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              SizedBox(height: 24.h),

                                              CustomText(
                                                text: "Message Type",
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: isDark
                                                    ? AppColors.darkForeground
                                                    : AppColors.foreground,
                                              ),

                                              SizedBox(height: 7.h),

                                              Container(
                                                width: double.infinity,
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 14.w,
                                                  vertical: 15.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.darkBackground
                                                      : AppColors.background,
                                                  borderRadius:
                                                      BorderRadius.circular(14.r),
                                                  border: Border.all(
                                                    color: AppColors.gold,
                                                    width: 1.2,
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: CustomText(
                                                        text:
                                                            "Purchase Invoice From Vendor",
                                                        fontSize: 13.sp,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors.darkForeground
                                                            : AppColors.foreground,
                                                      ),
                                                    ),

                                                    Icon(
                                                      Icons.keyboard_arrow_down_rounded,
                                                      size: 23.sp,
                                                      color: isDark? AppColors.darkMutedForeground : AppColors.mutedForeground,
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              SizedBox(height: 22.h),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: _sheetTextField(
                                                      isDark: isDark,
                                                      label: "Sender Mobile",
                                                      value: "+919876543210",
                                                    ),
                                                  ),

                                                  SizedBox(width: 12.w),

                                                  Expanded(
                                                    child: _sheetTextField(
                                                      isDark: isDark,
                                                      label: "Sender Name",
                                                      value: "Sharma Traders",
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              SizedBox(height: 22.h),

                                              // ==========================================
                                              // MESSAGE TEXT
                                              // ==========================================
                                              CustomText(
                                                text: "Message Text",
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: isDark
                                                    ? AppColors.darkForeground
                                                    : AppColors.foreground,
                                              ),

                                              SizedBox(height: 7.h),

                                              Container(
                                                width: double.infinity,
                                                height: 125.h,
                                                padding: EdgeInsets.all(14.w),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.darkBackground
                                                      : AppColors.background,
                                                  borderRadius:
                                                      BorderRadius.circular(14.r),
                                                  border: Border.all(
                                                    color: isDark
                                                        ? AppColors.darkGreyDark
                                                        : AppColors.border,
                                                  ),
                                                ),
                                                child: CustomText(
                                                  text:
                                                      "Please find attached invoice / order",
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: isDark
                                                      ? AppColors
                                                            .darkMutedForeground
                                                      : AppColors.mutedForeground,
                                                ),
                                              ),

                                              SizedBox(height: 22.h),

                                              // ==========================================
                                              // ATTACHMENT
                                              // ==========================================
                                              CustomText(
                                                text: "Attachment",
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: isDark
                                                    ? AppColors.darkForeground
                                                    : AppColors.foreground,
                                              ),

                                              SizedBox(height: 7.h),

                                              Container(
                                                width: double.infinity,
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 14.w,
                                                  vertical: 15.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.darkBackground
                                                      : AppColors.background,
                                                  borderRadius:
                                                      BorderRadius.circular(14.r),
                                                  border: Border.all(
                                                    color: isDark
                                                        ? AppColors.darkGreyDark
                                                        : AppColors.border,
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    CustomText(
                                                      text: "Choose file",
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w600,
                                                      color: isDark
                                                          ? AppColors
                                                                .darkForeground
                                                          : AppColors.foreground,
                                                    ),

                                                    SizedBox(width: 5.w),

                                                    Expanded(
                                                      child: CustomText(
                                                        text: "No file chosen",
                                                        fontSize: 12.sp,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                        maxLines: 1,
                                                        overflow:
                                                            TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              SizedBox(height: 20.h),

                                              // ==========================================
                                              // ADD TO INBOX BUTTON
                                              // ==========================================
                                              Align(
                                                alignment: Alignment.centerRight,
                                                child: SizedBox(
                                                  height: 48.h,
                                                  child: ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    style: ElevatedButton.styleFrom(
                                                      backgroundColor:
                                                          AppColors.primaryLight,
                                                      foregroundColor: AppColors
                                                          .darkBackground,
                                                      elevation: 0,
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            horizontal: 24.w,
                                                          ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              14.r,
                                                            ),
                                                      ),
                                                    ),
                                                    child: CustomText(
                                                      text: "Add To Inbox",
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w700,
                                                      color: AppColors
                                                          .darkBackground,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 13.w,
                                    vertical: 10.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? AppColors.darkBackground
                                        : AppColors.secondary,
                                    borderRadius: BorderRadius.circular(14.r),
                                    border: Border.all(
                                      color: AppColors.primaryLight.withOpacity(
                                        0.15,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Iconsax.magicpen,
                                        size: 17.sp,
                                        color: AppColors.primaryLight,
                                      ),

                                      SizedBox(width: 7.w),

                                      CustomText(
                                        text: "Simulate Message",
                                        fontSize: 13.sp,
                                        color: isDark
                                            ? AppColors.darkForeground
                                            : AppColors.foreground,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20.h),
                          ListView.builder(
                            itemCount: getWhatAppMassgae.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemBuilder: (context, index) {
                              final message = getWhatAppMassgae[index];

                              return Container(
                                width: double.infinity,
                                margin: EdgeInsets.only(bottom: 12.h),
                                padding: EdgeInsets.all(10.w),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.darkBackground.withOpacity(0.45)
                                      : AppColors.card,
                                  borderRadius: BorderRadius.circular(16.r),
                                  border: Border.all(
                                    color: isDark
                                        ? AppColors.primaryLight.withOpacity(0.12)
                                        : AppColors.border,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // ==========================================
                                    // MESSAGE HEADER
                                    // ==========================================
                                    Row(
                                      children: [
                                        Icon(
                                          Iconsax.message,
                                          size: 18.sp,
                                          color: AppColors.primaryLight,
                                        ),

                                        SizedBox(width: 9.w),

                                        // FROM NAME / NUMBER
                                        Expanded(
                                          child: CustomText(
                                            text: message.fromName?.isNotEmpty == true
                                                ? message.fromName!
                                                : message.fromNumber?.isNotEmpty == true
                                                ? message.fromNumber!
                                                : "Unknown Sender",
                                            fontSize: 14.sp,
                                            color: isDark
                                                ? AppColors.darkForeground
                                                : AppColors.foreground,
                                            fontWeight: FontWeight.w700,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),

                                        SizedBox(width: 8.w),

                                        // ==========================================
                                        // INTENT
                                        // ==========================================
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10.w,
                                            vertical: 5.h,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(20.r),
                                            border: Border.all(
                                              color: isDark
                                                  ? AppColors.darkGreyDark
                                                  : AppColors.border,
                                            ),
                                          ),
                                          child: CustomText(
                                            text: message.intent == "sales_order"
                                                ? "Sales Order"
                                                : message.intent == "purchase_invoice"
                                                ? "Purchase Invoice"
                                                : message.intent ?? "Message",
                                            fontSize: 10.sp,
                                            color: isDark
                                                ? AppColors.darkForeground
                                                : AppColors.foreground,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),

                                        SizedBox(width: 8.w),

                                        // ==========================================
                                        // STATUS
                                        // ==========================================
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10.w,
                                            vertical: 5.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.success.withOpacity(0.12),
                                            borderRadius: BorderRadius.circular(20.r),
                                          ),
                                          child: CustomText(
                                            text: message.status == "approved"
                                                ? "Approved"
                                                : message.status ?? "Pending",
                                            fontSize: 10.sp,
                                            color: AppColors.successLight,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),

                                        SizedBox(width: 8.w),

                                        // ==========================================
                                        // DATE
                                        // ==========================================
                                        CustomText(
                                          text: _formatDate(message.receivedAt),
                                          fontSize: 10.sp,
                                          color: isDark
                                              ? AppColors.darkMutedForeground
                                              : AppColors.mutedForeground,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 12.h),

                                    // ==========================================
                                    // MESSAGE BODY
                                    // ==========================================
                                    if (message.body?.isNotEmpty == true)
                                      CustomText(
                                        text: message.body!,
                                        fontSize: 11.sp,
                                        color: isDark
                                            ? AppColors.darkForeground
                                            : AppColors.foreground,
                                        fontWeight: FontWeight.w500,
                                      ),

                                    SizedBox(height: 8.h),

                                    // ==========================================
                                    // APPROVAL MESSAGE
                                    // ==========================================
                                    CustomText(
                                      text: "New Party Detected — Draft Created For Approval",
                                      fontSize: 11.sp,
                                      color: isDark
                                          ? AppColors.darkMutedForeground
                                          : AppColors.mutedForeground,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                        ],
                      ),
                    ),

                    SizedBox(height: 10.h),
                    CustomCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Connection",
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.darkForeground
                                : AppColors.foreground,
                          ),

                          SizedBox(height: 5.h),

                          CustomText(
                            text:
                                "Meta WhatsApp Cloud API details for your business number.",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: isDark
                                ? AppColors.darkMutedForeground
                                : AppColors.mutedForeground,
                          ),

                          SizedBox(height: 22.h),
                          Row(
                            children: [
                              Expanded(
                                child: CustomText(
                                  text: "Enable WhatsApp Intake",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: isDark
                                      ? AppColors.darkForeground
                                      : AppColors.foreground,
                                ),
                              ),

                              Switch(
                                value: true,
                                onChanged: (value) {},
                                activeColor: AppColors.primaryLight,
                                activeTrackColor: AppColors.primary.withOpacity(
                                  0.35,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              Expanded(
                                child: CustomText(
                                  text: "Auto Create Dispatch Order",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: isDark
                                      ? AppColors.darkForeground
                                      : AppColors.foreground,
                                ),
                              ),

                              Switch(
                                value: true,
                                onChanged: (value) {},
                                activeColor: AppColors.primaryLight,
                                activeTrackColor: AppColors.primary.withOpacity(
                                  0.35,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 18.h),
                          CustomText(
                            text: "Business Number",
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.darkForeground
                                : AppColors.foreground,
                          ),

                          SizedBox(height: 7.h),

                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 14.h,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkBackground.withOpacity(0.45)
                                  : AppColors.muted.withOpacity(0.30),
                              borderRadius: BorderRadius.circular(14.r),
                              border: Border.all(
                                color: isDark
                                    ? AppColors.primaryLight.withOpacity(0.12)
                                    : AppColors.border,
                              ),
                            ),
                            child: CustomText(
                              text: "Auto Invoice reading",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                            ),
                          ),

                          SizedBox(height: 16.h),
                          CustomText(
                            text: "Phone Number ID",
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.darkForeground
                                : AppColors.foreground,
                          ),

                          SizedBox(height: 7.h),

                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 14.h,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkBackground.withOpacity(0.45)
                                  : AppColors.muted.withOpacity(0.30),
                              borderRadius: BorderRadius.circular(14.r),
                              border: Border.all(
                                color: isDark
                                    ? AppColors.primaryLight.withOpacity(0.12)
                                    : AppColors.border,
                              ),
                            ),
                            child: CustomText(
                              text: "Auto Invoice reading",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                            ),
                          ),

                          SizedBox(height: 16.h),
                          CustomText(
                            text: "WABA ID",
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.darkForeground
                                : AppColors.foreground,
                          ),

                          SizedBox(height: 7.h),

                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 14.h,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkBackground.withOpacity(0.45)
                                  : AppColors.muted.withOpacity(0.30),
                              borderRadius: BorderRadius.circular(14.r),
                              border: Border.all(
                                color: isDark
                                    ? AppColors.primaryLight.withOpacity(0.12)
                                    : AppColors.border,
                              ),
                            ),
                            child: CustomText(
                              text: "Auto Invoice reading",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                            ),
                          ),

                          SizedBox(height: 18.h),

                          SizedBox(
                            width: double.infinity,
                            height: 48.h,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryLight,
                                foregroundColor: AppColors.darkBackground,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14.r),
                                ),
                              ),
                              child: CustomText(
                                text: "Save Connection",
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.darkBackground,
                              ),
                            ),
                          ),

                          SizedBox(height: 16.h),

                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(14.w),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkSecondary.withOpacity(0.55)
                                  : AppColors.secondary.withOpacity(0.65),
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                            child: CustomText(
                              text:
                                  "Webhook URL: /api/public/hooks/whatsapp — add this in Meta once your number is approved.",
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

                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            );}
          ),
        ],
      ),
    );
  }

  Widget _sheetTextField({
    required bool isDark,
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.darkForeground : AppColors.foreground,
        ),

        SizedBox(height: 7.h),

        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkBackground : AppColors.background,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: isDark ? AppColors.darkGreyDark : AppColors.border,
            ),
          ),
          child: CustomText(
            text: value,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: isDark
                ? AppColors.darkMutedForeground
                : AppColors.mutedForeground,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
  String _formatDate(dynamic date) {
    if (date == null || date.toString().isEmpty) {
      return "";
    }

    try {
      final parsedDate = DateTime.parse(date.toString());

      return "${parsedDate.day.toString().padLeft(2, '0')} "
          "${_monthName(parsedDate.month)} "
          "${parsedDate.year}";
    } catch (e) {
      return date.toString();
    }
  }

  String _monthName(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];

    return months[month - 1];
  }
}
