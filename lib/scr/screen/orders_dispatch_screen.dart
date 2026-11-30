import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/order_controller.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_dropdown.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class OrdersDispatchScreen extends StatefulWidget {
  const OrdersDispatchScreen({super.key});

  @override
  State<OrdersDispatchScreen> createState() => _OrdersDispatchScreenState();
}

class _OrdersDispatchScreenState extends State<OrdersDispatchScreen> {
  bool isSalesOrder = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrderController>().getSalesOrdertApi(context);
      context.read<OrderController>().getdispathordertApi(context);
    });
  }
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        children: [
          const CustomAppBar(title: 'Orders & Dispatch'),
          SizedBox(height: 10.h),
          Consumer<OrderController>(
            builder: (context,orderVM,_){
              final getSalesOrder = orderVM.getSalesOrders?.data??[];
              final getDispathOrder=orderVM.getDispathOrders?.data??[];
            return Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 0.h),
                child: Column(
                  children: [
                    CustomText(
                      text:
                          "Sales orders captured from WhatsApp, with dispatch orders raised automatically.",
                      color: isDark
                          ? AppColors.darkMutedForeground
                          : AppColors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: 10.h),
                    Expanded(
                      child: CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 45.h,
                              padding: EdgeInsets.all(3.w),
                              decoration: BoxDecoration(
                                color: const Color(0xFF124F43),
                                borderRadius: BorderRadius.circular(28.r),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          isSalesOrder = true;
                                        });
                                      },
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        height: 42.h,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: isSalesOrder
                                              ? const Color(0xFF063B31)
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(24.r),
                                        ),
                                        child: CustomText(
                                          text: "Sales Orders",
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: isSalesOrder
                                              ? Colors.white
                                              : Colors.white70,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          isSalesOrder = false;
                                        });
                                      },
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        height: 42.h,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: !isSalesOrder
                                              ? const Color(0xFF063B31)
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(24.r),
                                        ),
                                        child: CustomText(
                                          text: "Dispatch Orders",
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: !isSalesOrder
                                              ? Colors.white
                                              : Colors.white70,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10.h),
                            CustomText(
                              text: isSalesOrder ? "Sales Orders" : "Dispatch Orders",
                              color: isDark ? AppColors.white : AppColors.black,
                              fontWeight: FontWeight.w400,
                            ),
                            CustomText(
                              text: isSalesOrder
                                  ? "Convert a confirmed order into a GST sales invoice."
                                  : "Manage and track your dispatched orders.",
                              color: isDark
                                  ? AppColors.darkMutedForeground
                                  : AppColors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: 10.h),

                            Expanded(
                              child: SingleChildScrollView(
                                child:isSalesOrder? ListView.builder(
                                  itemCount: getSalesOrder.length,
                                  shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                  padding: EdgeInsets.zero,
                                  itemBuilder: (context, index) {
                                    final getSalesOrderData=getSalesOrder[index];
                                   return Container(
                                    padding: EdgeInsets.all(16.w),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? AppColors.darkSecondary.withOpacity(0.45)
                                          : AppColors.card,
                                      borderRadius: BorderRadius.circular(20.r),
                                      border: Border.all(
                                        color: isDark
                                            ? AppColors.primaryLight.withOpacity(0.12)
                                            : AppColors.border,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: isDark
                                              ? Colors.black.withOpacity(0.12)
                                              : AppColors.primary.withOpacity(0.05),
                                          blurRadius: 20,
                                          offset: const Offset(0, 7),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              height: 44.w,
                                              width: 44.w,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    AppColors.primaryLight.withOpacity(
                                                      0.18,
                                                    ),
                                                    AppColors.primary.withOpacity(0.08),
                                                  ],
                                                ),
                                                borderRadius: BorderRadius.circular(13.r),
                                              ),
                                              child: Icon(
                                                Iconsax.receipt_item,
                                                size: 21.sp,
                                                color: AppColors.primaryLight,
                                              ),
                                            ),

                                            SizedBox(width: 11.w),

                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  CustomText(
                                                    text: "Order Details",
                                                    fontSize: 13.sp,
                                                    fontWeight: FontWeight.w600,
                                                    color: isDark
                                                        ? AppColors.darkForeground
                                                        : AppColors.foreground,
                                                  ),

                                                  SizedBox(height: 3.h),

                                                  CustomText(
                                                    text: getSalesOrderData.number??"",
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors.primaryLight,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 16.h),

                                        Container(
                                          padding: EdgeInsets.all(12.w),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? AppColors.darkBackground.withOpacity(0.45)
                                                : AppColors.muted.withOpacity(0.30),
                                            borderRadius: BorderRadius.circular(14.r),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                height: 38.w,
                                                width: 38.w,
                                                decoration: BoxDecoration(
                                                  color: AppColors.primaryLight.withOpacity(
                                                    0.10,
                                                  ),
                                                  borderRadius: BorderRadius.circular(11.r),
                                                ),
                                                child: Icon(
                                                  Iconsax.user,
                                                  size: 18.sp,
                                                  color: AppColors.primaryLight,
                                                ),
                                              ),

                                              SizedBox(width: 10.w),

                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text: "Customer",
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.w500,
                                                      color: isDark
                                                          ? AppColors.darkMutedForeground
                                                          : AppColors.mutedForeground,
                                                    ),

                                                    SizedBox(height: 3.h),

                                                    CustomText(
                                                      text: getSalesOrderData.customerNameSnapshot??"",
                                                      fontSize: 13.sp,
                                                      fontWeight: FontWeight.w700,
                                                      color: isDark
                                                          ? AppColors.darkForeground
                                                          : AppColors.foreground,
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              Icon(
                                                Iconsax.arrow_right_3,
                                                size: 17.sp,
                                                color: isDark
                                                    ? AppColors.darkMutedForeground
                                                    : AppColors.mutedForeground,
                                              ),
                                            ],
                                          ),
                                        ),

                                        SizedBox(height: 10.h),

                                        Row(
                                          children: [
                                            // ORDER DATE
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.darkBackground
                                                            .withOpacity(0.45)
                                                      : AppColors.muted.withOpacity(0.30),
                                                  borderRadius: BorderRadius.circular(14.r),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      height: 34.w,
                                                      width: 34.w,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.primaryLight
                                                            .withOpacity(0.10),
                                                        borderRadius: BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                      ),
                                                      child: Icon(
                                                        Iconsax.calendar_1,
                                                        size: 17.sp,
                                                        color: AppColors.primaryLight,
                                                      ),
                                                    ),

                                                    SizedBox(width: 8.w),

                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                        children: [
                                                          CustomText(
                                                            text: "Order Date",
                                                            fontSize: 9.sp,
                                                            fontWeight: FontWeight.w500,
                                                            color: isDark
                                                                ? AppColors
                                                                      .darkMutedForeground
                                                                : AppColors.mutedForeground,
                                                          ),

                                                          SizedBox(height: 3.h),

                                                          CustomText(
                                                            text: getSalesOrderData.orderDate??"",
                                                            fontSize: 11.sp,
                                                            fontWeight: FontWeight.w700,
                                                            color: isDark
                                                                ? AppColors.darkForeground
                                                                : AppColors.foreground,
                                                            maxLines: 1,
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),

                                            SizedBox(width: 9.w),

                                            // EXPECTED
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.darkBackground
                                                            .withOpacity(0.45)
                                                      : AppColors.muted.withOpacity(0.30),
                                                  borderRadius: BorderRadius.circular(14.r),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      height: 34.w,
                                                      width: 34.w,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.error.withOpacity(
                                                          0.10,
                                                        ),
                                                        borderRadius: BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                      ),
                                                      child: Icon(
                                                        Iconsax.timer_1,
                                                        size: 17.sp,
                                                        color: AppColors.error,
                                                      ),
                                                    ),

                                                    SizedBox(width: 8.w),

                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                        children: [
                                                          CustomText(
                                                            text: "Expected",
                                                            fontSize: 9.sp,
                                                            fontWeight: FontWeight.w500,
                                                            color: isDark
                                                                ? AppColors
                                                                      .darkMutedForeground
                                                                : AppColors.mutedForeground,
                                                          ),

                                                          SizedBox(height: 3.h),

                                                          CustomText(
                                                            text: getSalesOrderData.expectedDeliveryDate??"",
                                                            fontSize: 11.sp,
                                                            fontWeight: FontWeight.w700,
                                                            color: isDark
                                                                ? AppColors.darkForeground
                                                                : AppColors.foreground,
                                                            maxLines: 1,
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 10.h),

                                        Row(
                                          children: [
                                            // VALUE
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  color: AppColors.primaryLight.withOpacity(
                                                    0.07,
                                                  ),
                                                  borderRadius: BorderRadius.circular(14.r),
                                                  border: Border.all(
                                                    color: AppColors.primaryLight
                                                        .withOpacity(0.10),
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      height: 34.w,
                                                      width: 34.w,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.primaryLight
                                                            .withOpacity(0.12),
                                                        borderRadius: BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                      ),
                                                      child: Icon(
                                                        Iconsax.money_3,
                                                        size: 17.sp,
                                                        color: AppColors.primaryLight,
                                                      ),
                                                    ),

                                                    SizedBox(width: 8.w),

                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                        children: [
                                                          CustomText(
                                                            text: "Value",
                                                            fontSize: 9.sp,
                                                            fontWeight: FontWeight.w500,
                                                            color: isDark
                                                                ? AppColors
                                                                      .darkMutedForeground
                                                                : AppColors.mutedForeground,
                                                          ),

                                                          SizedBox(height: 3.h),

                                                          CustomText(
                                                            text: getSalesOrderData.total.toString(),
                                                            fontSize: 12.sp,
                                                            fontWeight: FontWeight.w700,
                                                            color: AppColors.primaryLight,
                                                            maxLines: 1,
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),

                                            SizedBox(width: 9.w),

                                            // STATUS
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.darkBackground.withOpacity(0.45)
                                                      : AppColors.muted.withOpacity(0.30),
                                                  borderRadius: BorderRadius.circular(14.r),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      height: 34.w,
                                                      width: 34.w,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.primaryLight
                                                            .withOpacity(0.10),
                                                        borderRadius: BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                      ),
                                                      child: Icon(
                                                        Iconsax.status,
                                                        size: 17.sp,
                                                        color: AppColors.primaryLight,
                                                      ),
                                                    ),

                                                    SizedBox(width: 8.w),

                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                        children: [
                                                          CustomText(
                                                            text: "Status",
                                                            fontSize: 9.sp,
                                                            fontWeight: FontWeight.w500,
                                                            color: isDark
                                                                ? AppColors
                                                                      .darkMutedForeground
                                                                : AppColors.mutedForeground,
                                                          ),

                                                          SizedBox(height: 3.h),

                                                          CustomText(
                                                            text: getSalesOrderData.status??"",
                                                            fontSize: 11.sp,
                                                            fontWeight: FontWeight.w700,
                                                            color: isDark
                                                                ? AppColors.darkForeground
                                                                : AppColors.foreground,
                                                            maxLines: 1,
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 12.h),

                                        Container(
                                          padding: EdgeInsets.all(10.w),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? AppColors.darkBackground.withOpacity(0.40)
                                                : AppColors.muted.withOpacity(0.25),
                                            borderRadius: BorderRadius.circular(14.r),
                                            border: Border.all(
                                              color: isDark
                                                  ? AppColors.primaryLight.withOpacity(0.08)
                                                  : AppColors.border.withOpacity(0.70),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              // ACTION ICON
                                              Container(
                                                height: 38.w,
                                                width: 38.w,
                                                decoration: BoxDecoration(
                                                  color: AppColors.primaryLight.withOpacity(
                                                    0.10,
                                                  ),
                                                  borderRadius: BorderRadius.circular(11.r),
                                                ),
                                                child: Icon(
                                                  Iconsax.flash_1,
                                                  size: 18.sp,
                                                  color: AppColors.primaryLight,
                                                ),
                                              ),

                                              SizedBox(width: 10.w),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text: "Action",
                                                      fontSize: 10.sp,
                                                      fontWeight: FontWeight.w500,
                                                      color: isDark
                                                          ? AppColors.darkMutedForeground
                                                          : AppColors.mutedForeground,
                                                    ),

                                                    SizedBox(height: 3.h),

                                                    CustomText(
                                                      text: "Manage Order",
                                                      fontSize: 11.sp,
                                                      fontWeight: FontWeight.w600,
                                                      color: isDark
                                                          ? AppColors.darkForeground
                                                          : AppColors.foreground,
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              GestureDetector(
                                                onTap: () {
                                                  // TODO: Invoiced action
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 12.w,
                                                    vertical: 9.h,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primaryLight
                                                        .withOpacity(0.10),
                                                    borderRadius: BorderRadius.circular(
                                                      11.r,
                                                    ),
                                                    border: Border.all(
                                                      color: AppColors.primaryLight
                                                          .withOpacity(0.18),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Icon(
                                                        Iconsax.receipt_item,
                                                        size: 16.sp,
                                                        color: AppColors.primaryLight,
                                                      ),

                                                      SizedBox(width: 6.w),

                                                      CustomText(
                                                        text: getSalesOrderData.status??"",
                                                        fontSize: 10.5.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: AppColors.primaryLight,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              SizedBox(width: 8.w),

                                              GestureDetector(
                                                onTap: () {
                                                  // TODO: WhatsApp action
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 11.w,
                                                    vertical: 9.h,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                      0xFF25D366,
                                                    ).withOpacity(0.10),
                                                    borderRadius: BorderRadius.circular(
                                                      11.r,
                                                    ),
                                                    border: Border.all(
                                                      color: const Color(
                                                        0xFF25D366,
                                                      ).withOpacity(0.20),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Icon(
                                                        Iconsax.message_text_1,
                                                        size: 16.sp,
                                                        color: const Color(0xFF25D366),
                                                      ),

                                                      SizedBox(width: 6.w),

                                                      CustomText(
                                                        text: getSalesOrderData.source??"",
                                                        fontSize: 10.5.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: const Color(0xFF25D366),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );}
                                ):ListView.builder(
                                  itemCount: getDispathOrder.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  padding: EdgeInsets.zero,
                                  itemBuilder: (context, index) {
                                    final getDispathSalesOrderData=getDispathOrder[index];
                                    return Container(
                                      padding: EdgeInsets.all(16.w),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.darkSecondary.withOpacity(0.45)
                                            : AppColors.card,
                                        borderRadius: BorderRadius.circular(20.r),
                                        border: Border.all(
                                          color: isDark
                                              ? AppColors.primaryLight.withOpacity(0.12)
                                              : AppColors.border,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: isDark
                                                ? Colors.black.withOpacity(0.12)
                                                : AppColors.primary.withOpacity(0.05),
                                            blurRadius: 20,
                                            offset: const Offset(0, 7),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.all(12.w),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors.darkBackground.withOpacity(0.45)
                                                        : AppColors.muted.withOpacity(0.30),
                                                    borderRadius: BorderRadius.circular(14.r),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        height: 38.w,
                                                        width: 38.w,
                                                        decoration: BoxDecoration(
                                                          color: AppColors.primaryLight.withOpacity(0.10),
                                                          borderRadius: BorderRadius.circular(11.r),
                                                        ),
                                                        child: Icon(
                                                          Iconsax.user,
                                                          size: 18.sp,
                                                          color: AppColors.primaryLight,
                                                        ),
                                                      ),

                                                      SizedBox(width: 10.w),

                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            CustomText(
                                                              text: "Dispatch No.",
                                                              fontSize: 9.5,
                                                              fontWeight: FontWeight.w500,
                                                              color: isDark
                                                                  ? AppColors.darkMutedForeground
                                                                  : AppColors.mutedForeground,
                                                            ),

                                                            SizedBox(height: 3.h),

                                                            CustomText(
                                                              text: getDispathSalesOrderData.number??"",
                                                              fontSize: 12.sp,
                                                              fontWeight: FontWeight.w700,
                                                              color: isDark
                                                                  ? AppColors.darkForeground
                                                                  : AppColors.foreground,
                                                              maxLines: 1,
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              SizedBox(width: 10.w),

                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.all(12.w),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors.darkBackground.withOpacity(0.45)
                                                        : AppColors.muted.withOpacity(0.30),
                                                    borderRadius: BorderRadius.circular(14.r),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        height: 38.w,
                                                        width: 38.w,
                                                        decoration: BoxDecoration(
                                                          color: AppColors.primaryLight.withOpacity(0.10),
                                                          borderRadius: BorderRadius.circular(11.r),
                                                        ),
                                                        child: Icon(
                                                          Iconsax.user,
                                                          size: 18.sp,
                                                          color: AppColors.primaryLight,
                                                        ),
                                                      ),

                                                      SizedBox(width: 10.w),

                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            CustomText(
                                                              text: "Customer",
                                                              fontSize: 9.5,
                                                              fontWeight: FontWeight.w500,
                                                              color: isDark
                                                                  ? AppColors.darkMutedForeground
                                                                  : AppColors.mutedForeground,
                                                            ),

                                                            SizedBox(height: 3.h),

                                                            CustomText(
                                                              text: getDispathSalesOrderData.customerNameSnapshot??"",
                                                              fontSize: 12.sp,
                                                              fontWeight: FontWeight.w700,
                                                              color: isDark
                                                                  ? AppColors.darkForeground
                                                                  : AppColors.foreground,
                                                              maxLines: 1,
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 10.h),
                                          Row(
                                            children: [
                                              // ORDER DATE
                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.all(11.w),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors.darkBackground.withOpacity(0.45)
                                                        : AppColors.muted.withOpacity(0.30),
                                                    borderRadius: BorderRadius.circular(14.r),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        height: 34.w,
                                                        width: 34.w,
                                                        decoration: BoxDecoration(
                                                          color: AppColors.primaryLight.withOpacity(0.10),
                                                          borderRadius: BorderRadius.circular(10.r),
                                                        ),
                                                        child: Icon(
                                                          Iconsax.calendar_1,
                                                          size: 17.sp,
                                                          color: AppColors.primaryLight,
                                                        ),
                                                      ),

                                                      SizedBox(width: 8.w),

                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            CustomText(
                                                              text: "Date",
                                                              fontSize: 9.sp,
                                                              fontWeight: FontWeight.w500,
                                                              color: isDark
                                                                  ? AppColors.darkMutedForeground
                                                                  : AppColors.mutedForeground,
                                                            ),

                                                            SizedBox(height: 3.h),

                                                            CustomText(
                                                              text: getDispathSalesOrderData.dispatchDate??"",
                                                              fontSize: 11.sp,
                                                              fontWeight: FontWeight.w700,
                                                              color: isDark
                                                                  ? AppColors.darkForeground
                                                                  : AppColors.foreground,
                                                              maxLines: 1,
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              SizedBox(width: 9.w),

                                              // EXPECTED
                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.all(2.w),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors.darkBackground.withOpacity(0.45)
                                                        : AppColors.muted.withOpacity(0.30),
                                                    borderRadius: BorderRadius.circular(14.r),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: CustomTextField(
                                                          hint: "TRANSPORTER ",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 10.h),
                                          Row(
                                            children: [
                                              // VALUE
                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.all(2.w),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors.darkBackground.withOpacity(0.45)
                                                        : AppColors.muted.withOpacity(0.30),
                                                    borderRadius: BorderRadius.circular(14.r),
                                                    border: Border.all(
                                                      color: AppColors.primaryLight.withOpacity(0.10),
                                                    ),
                                                  ),
                                                  child: CustomTextField(
                                                    hint: "MH12AB1234",
                                                  ),
                                                ),
                                              ),

                                              SizedBox(width: 9.w),

                                              // STATUS
                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.all(2.w),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors.darkBackground.withOpacity(0.45)
                                                        : AppColors.muted.withOpacity(0.30),
                                                    borderRadius: BorderRadius.circular(14.r),
                                                  ),
                                                  child: CustomDropdown(
                                                    hint: "Status",
                                                    items: [
                                                      DropdownMenuItem(
                                                        value: "Pending",
                                                        child: CustomText(
                                                          text: "Pending",
                                                          fontSize: 12.sp,
                                                          fontWeight: FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors.darkForeground
                                                              : AppColors.foreground,
                                                        ),
                                                      ),

                                                      DropdownMenuItem(
                                                        value: "Dispatched",
                                                        child: CustomText(
                                                          text: "Dispatched",
                                                          fontSize: 12.sp,
                                                          fontWeight: FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors.darkForeground
                                                              : AppColors.foreground,
                                                        ),
                                                      ),

                                                      DropdownMenuItem(
                                                        value: "Delivered",
                                                        child: CustomText(
                                                          text: "Delivered",
                                                          fontSize: 12.sp,
                                                          fontWeight: FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors.darkForeground
                                                              : AppColors.foreground,
                                                        ),
                                                      ),

                                                      DropdownMenuItem(
                                                        value: "Cancelled",
                                                        child: CustomText(
                                                          text: "Cancelled",
                                                          fontSize: 12.sp,
                                                          fontWeight: FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors.darkForeground
                                                              : AppColors.foreground,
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
                                    );
                                  },
                                )
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );}
          ),
        ],
      ),
    );
  }
}
