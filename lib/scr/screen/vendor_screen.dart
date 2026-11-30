import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/vendor_controller.dart';
import 'package:fattura_book_new_15_aug/scr/screen/new_vendor_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/vendor_details_screen.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class VendorScreen extends StatefulWidget {
  const VendorScreen({super.key});

  @override
  State<VendorScreen> createState() => _VendorScreenState();
}

class _VendorScreenState extends State<VendorScreen> {
  final TextEditingController searchController = TextEditingController();

  Future<void> _openVendorForm({String? vendorId}) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => NewVendorScreen(vendorId: vendorId),
      ),
    );
    if (!mounted) return;
    await context.read<VendorController>().getVendorApi(context);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<VendorController>().getVendorApi(context);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        children: [
          CustomAppBar(title: "Vendor"),
          Expanded(
            child: Consumer<VendorController>(
              builder: (context, customerVM, _) {
                final getCustomer = customerVM.getVendor?.data ?? [];

                final searchText = searchController.text.trim().toLowerCase();

                final filteredCustomer = getCustomer.where((vendor) {
                  final vendorName = (vendor.name ?? "").trim().toLowerCase();

                  return vendorName.contains(searchText);
                }).toList();
                if (customerVM.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(trackGap: 1),
                  );
                }

                return SingleChildScrollView(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 10.h,
                    ),
                    color: isDark
                        ? AppColors.darkBackground
                        : AppColors.background,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text: "${getCustomer.length} vendors",
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              maxLines: 2,
                              color: isDark
                                  ? AppColors.darkMutedForeground
                                  : AppColors.mutedForeground,
                            ),
                            SizedBox(width: 12.w),

                            Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () => _openVendorForm(),
                                borderRadius: BorderRadius.circular(18.r),
                                child: Container(
                                  height: 36.h,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryLight,
                                    borderRadius: BorderRadius.circular(12.r),
                                    border: Border.all(
                                      color: AppColors.primaryLight,
                                      width: 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(
                                          0.18,
                                        ),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Iconsax.add,
                                        size: 21.sp,
                                        color: AppColors.darkBackground,
                                      ),

                                      SizedBox(width: 8.w),
                                      CustomText(
                                        text: 'New Vendor',
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.darkBackground,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15.h),
                        CustomTextField(
                          controller: searchController,
                          hint: 'Search vendor name...',
                          prefixIcon: Iconsax.search_normal_1,
                          keyboardType: TextInputType.text,
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                        SizedBox(height: 15.h),
                        if (filteredCustomer.isEmpty)
                          Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 30.h),
                              child: CustomText(
                                text: "No Vendor Details",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                              ),
                            ),
                          )
                        else ListView.builder(
                          itemCount: filteredCustomer.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemBuilder: (context, index) {
                            final data = filteredCustomer[index];
                            return GestureDetector(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context) => VendorDetailsScreen(vendroId: data.id,)));
                              },
                              child: Padding(
                                padding: EdgeInsets.only(bottom: 12.h),
                                child: CustomCard(
                                  padding: EdgeInsets.zero,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.fromLTRB(
                                          14.w,
                                          14.h,
                                          14.w,
                                          12.h,
                                        ),
                                        child: Row(
                                          children: [
                                            // Customer Icon
                                            Container(
                                              height: 44.h,
                                              width: 44.w,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    AppColors.primaryLight
                                                        .withOpacity(0.18),
                                                    AppColors.primary.withOpacity(
                                                      0.08,
                                                    ),
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(12.r),
                                                border: Border.all(
                                                  color: AppColors.primaryLight
                                                      .withOpacity(0.20),
                                                ),
                                              ),
                                              child: Icon(
                                                Iconsax.user,
                                                size: 20.sp,
                                                color: AppColors.primaryLight,
                                              ),
                                            ),

                                            SizedBox(width: 11.w),

                                            // Name + Email
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  CustomText(
                                                    text: data.name ?? "N/A",
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w700,
                                                    color: isDark
                                                        ? AppColors.darkForeground
                                                        : AppColors.foreground,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),

                                                  SizedBox(height: 3.h),

                                                  Row(
                                                    children: [
                                                      Icon(
                                                        Iconsax.sms,
                                                        size: 12.sp,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),

                                                      SizedBox(width: 4.w),

                                                      Expanded(
                                                        child: CustomText(
                                                          text:
                                                              data
                                                                      .email
                                                                      ?.isNotEmpty ==
                                                                  true
                                                              ? data.email!
                                                              : "No email",
                                                          fontSize: 11,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkMutedForeground
                                                              : AppColors
                                                                    .mutedForeground,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),

                                            SizedBox(width: 8.w),

                                            // RCM Status
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 8.w,
                                                vertical: 5.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: data.rcmApplicable == true
                                                    ? AppColors.primary
                                                          .withOpacity(0.10)
                                                    : AppColors.grey.withOpacity(
                                                        0.10,
                                                      ),
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    data.rcmApplicable == true
                                                        ? Iconsax.tick_circle
                                                        : Iconsax.close_circle,
                                                    size: 13.sp,
                                                    color:
                                                        data.rcmApplicable == true
                                                        ? AppColors.primaryLight
                                                        : AppColors.grey,
                                                  ),

                                                  SizedBox(width: 4.w),

                                                  CustomText(
                                                    text:
                                                        data.rcmApplicable == true
                                                        ? "RCM"
                                                        : "No RCM",
                                                    fontSize: 9.5,
                                                    fontWeight: FontWeight.w700,
                                                    color:
                                                        data.rcmApplicable == true
                                                        ? AppColors.primaryLight
                                                        : AppColors.grey,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Divider
                                      Divider(
                                        height: 1,
                                        color: isDark
                                            ? AppColors.primaryLight.withOpacity(
                                                0.10,
                                              )
                                            : AppColors.border,
                                      ),

                                      Padding(
                                        padding: EdgeInsets.fromLTRB(
                                          14.w,
                                          12.h,
                                          14.w,
                                          0,
                                        ),
                                        child: Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 11.w,
                                            vertical: 10.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? AppColors.darkMuted.withOpacity(
                                                    0.35,
                                                  )
                                                : AppColors.muted.withOpacity(
                                                    0.65,
                                                  ),
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                            border: Border.all(
                                              color: isDark
                                                  ? AppColors.primaryLight
                                                        .withOpacity(0.08)
                                                  : AppColors.border.withOpacity(
                                                      0.8,
                                                    ),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Iconsax.receipt_2,
                                                size: 16.sp,
                                                color: AppColors.primaryLight,
                                              ),

                                              SizedBox(width: 8.w),

                                              CustomText(
                                                text: "GSTIN",
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: isDark
                                                    ? AppColors
                                                          .darkMutedForeground
                                                    : AppColors.mutedForeground,
                                              ),

                                              const Spacer(),

                                              Flexible(
                                                child: CustomText(
                                                  text:
                                                      data.gstin?.isNotEmpty ==
                                                          true
                                                      ? data.gstin!
                                                      : "Not Available",
                                                  fontSize: 12.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: isDark
                                                      ? AppColors.darkForeground
                                                      : AppColors.foreground,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  textAlign: TextAlign.end,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      SizedBox(height: 10.h),

                                      // ============================================================
                                      // CUSTOMER INFORMATION
                                      // ============================================================
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 14.w,
                                        ),
                                        child: Row(
                                          children: [
                                            // Contact
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.darkCard
                                                      : AppColors.card,
                                                  borderRadius:
                                                      BorderRadius.circular(10.r),
                                                  border: Border.all(
                                                    color: isDark
                                                        ? AppColors.primaryLight
                                                              .withOpacity(0.08)
                                                        : AppColors.border,
                                                  ),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Icon(
                                                          Iconsax.profile_2user,
                                                          size: 14.sp,
                                                          color: AppColors
                                                              .primaryLight,
                                                        ),

                                                        SizedBox(width: 5.w),

                                                        CustomText(
                                                          text: "Contact",
                                                          fontSize: 10.5,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkMutedForeground
                                                              : AppColors
                                                                    .mutedForeground,
                                                        ),
                                                      ],
                                                    ),

                                                    SizedBox(height: 6.h),

                                                    CustomText(
                                                      text:
                                                          data
                                                                  .contact
                                                                  ?.isNotEmpty ==
                                                              true
                                                          ? data.contact!
                                                          : "Not Available",
                                                      fontSize: 12.5,
                                                      fontWeight: FontWeight.w700,
                                                      color: isDark
                                                          ? AppColors
                                                                .darkForeground
                                                          : AppColors.foreground,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),

                                            SizedBox(width: 9.w),

                                            // Mobile
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.darkCard
                                                      : AppColors.card,
                                                  borderRadius:
                                                      BorderRadius.circular(10.r),
                                                  border: Border.all(
                                                    color: isDark
                                                        ? AppColors.primaryLight
                                                              .withOpacity(0.08)
                                                        : AppColors.border,
                                                  ),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Icon(
                                                          Iconsax.call,
                                                          size: 14.sp,
                                                          color: AppColors
                                                              .primaryLight,
                                                        ),

                                                        SizedBox(width: 5.w),

                                                        CustomText(
                                                          text: "Mobile",
                                                          fontSize: 10.5,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkMutedForeground
                                                              : AppColors
                                                                    .mutedForeground,
                                                        ),
                                                      ],
                                                    ),

                                                    SizedBox(height: 6.h),

                                                    CustomText(
                                                      text:
                                                          data
                                                                  .mobile
                                                                  ?.isNotEmpty ==
                                                              true
                                                          ? data.mobile!
                                                          : "Not Available",
                                                      fontSize: 12.5,
                                                      fontWeight: FontWeight.w700,
                                                      color: isDark
                                                          ? AppColors
                                                                .darkForeground
                                                          : AppColors.foreground,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      SizedBox(height: 9.h),

                                      // ============================================================
                                      // STATE + CREDIT
                                      // ============================================================
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 14.w,
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  color: AppColors.primary
                                                      .withOpacity(0.06),
                                                  borderRadius:
                                                      BorderRadius.circular(10.r),
                                                  border: Border.all(
                                                    color: AppColors.primaryLight
                                                        .withOpacity(0.10),
                                                  ),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text: "State",
                                                      fontSize: 10.5,
                                                      fontWeight: FontWeight.w600,
                                                      color: isDark
                                                          ? AppColors
                                                                .darkMutedForeground
                                                          : AppColors
                                                                .mutedForeground,
                                                    ),

                                                    SizedBox(height: 5.h),

                                                    Row(
                                                      children: [
                                                        Icon(
                                                          Iconsax.location,
                                                          size: 14.sp,
                                                          color: AppColors
                                                              .primaryLight,
                                                        ),

                                                        SizedBox(width: 5.w),

                                                        Expanded(
                                                          child: CustomText(
                                                            text:
                                                                data
                                                                        .state
                                                                        ?.isNotEmpty ==
                                                                    true
                                                                ? data.state!
                                                                : "Not Available",
                                                            fontSize: 12.5,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            color: isDark
                                                                ? AppColors
                                                                      .darkForeground
                                                                : AppColors
                                                                      .foreground,
                                                            maxLines: 1,
                                                            overflow: TextOverflow
                                                                .ellipsis,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),

                                            SizedBox(width: 9.w),

                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  color: AppColors.gold
                                                      .withOpacity(0.07),
                                                  borderRadius:
                                                      BorderRadius.circular(10.r),
                                                  border: Border.all(
                                                    color: AppColors.gold
                                                        .withOpacity(0.15),
                                                  ),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text: "Credit Period",
                                                      fontSize: 10.5,
                                                      fontWeight: FontWeight.w600,
                                                      color: isDark
                                                          ? AppColors
                                                                .darkMutedForeground
                                                          : AppColors
                                                                .mutedForeground,
                                                    ),

                                                    SizedBox(height: 5.h),

                                                    Row(
                                                      children: [
                                                        Icon(
                                                          Iconsax.timer_1,
                                                          size: 14.sp,
                                                          color: AppColors.gold,
                                                        ),

                                                        SizedBox(width: 5.w),

                                                        CustomText(
                                                          text:
                                                              "${data.creditPeriod ?? 0} Days",
                                                          fontSize: 12.5,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkForeground
                                                              : AppColors
                                                                    .foreground,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                                        child: Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(12.w),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? AppColors.darkSecondary
                                                : AppColors.secondary,
                                            borderRadius: BorderRadius.circular(10.r),
                                          ),
                                          child: Wrap(
                                            alignment: WrapAlignment.spaceBetween,
                                            crossAxisAlignment: WrapCrossAlignment.center,
                                            spacing: 12,
                                            runSpacing: 6,
                                            children: [
                                              CustomText(
                                                text: 'Opening Balance',
                                                fontSize: 12,
                                                color: isDark
                                                    ? AppColors.darkMutedForeground
                                                    : AppColors.mutedForeground,
                                              ),
                                              CustomText(
                                                text: '₹${(data.openingBalance ?? 0).toStringAsFixed(2)}',
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                                color: isDark
                                                    ? AppColors.successLight
                                                    : AppColors.primary,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (data.notes?.isNotEmpty == true) ...[
                                        SizedBox(height: 10.h),

                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 14.w,
                                          ),
                                          child: Container(
                                            width: double.infinity,
                                            padding: EdgeInsets.all(11.w),
                                            decoration: BoxDecoration(
                                              color: isDark
                                                  ? AppColors.darkMuted
                                                        .withOpacity(0.30)
                                                  : AppColors.muted.withOpacity(
                                                      0.55,
                                                    ),
                                              borderRadius: BorderRadius.circular(
                                                10.r,
                                              ),
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: 30.h,
                                                  width: 30.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primary
                                                        .withOpacity(0.10),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8.r,
                                                        ),
                                                  ),
                                                  child: Icon(
                                                    Iconsax.note_text,
                                                    size: 15.sp,
                                                    color: AppColors.primaryLight,
                                                  ),
                                                ),

                                                SizedBox(width: 9.w),

                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      CustomText(
                                                        text: "Notes",
                                                        fontSize: 10.5,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),

                                                      SizedBox(height: 3.h),

                                                      CustomText(
                                                        text: data.notes!,
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkForeground
                                                            : AppColors
                                                                  .foreground,
                                                        maxLines: 2,
                                                        overflow:
                                                            TextOverflow.ellipsis,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],

                                      SizedBox(height: 12.h),

                                      Container(
                                        padding: EdgeInsets.fromLTRB(
                                          14.w,
                                          10.h,
                                          14.w,
                                          12.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.darkMuted.withOpacity(
                                                  0.18,
                                                )
                                              : AppColors.muted.withOpacity(0.30),
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(14.r),
                                            bottomRight: Radius.circular(14.r),
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            // Created date
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Iconsax.calendar_1,
                                                    size: 13.sp,
                                                    color: isDark
                                                        ? AppColors
                                                              .darkMutedForeground
                                                        : AppColors
                                                              .mutedForeground,
                                                  ),

                                                  SizedBox(width: 5.w),

                                                  Flexible(
                                                    child: CustomText(
                                                      text: data.createdAt
                                                          .toString(),
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.w500,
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

                                            // Edit
                                            Material(
                                              color: Colors.transparent,
                                              child: InkWell(
                                                onTap: () => _openVendorForm(vendorId: data.id),
                                                borderRadius:
                                                    BorderRadius.circular(10.r),
                                                child: Container(
                                                  height: 36.h,
                                                  width: 36.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primary
                                                        .withOpacity(0.10),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                    border: Border.all(
                                                      color: AppColors
                                                          .primaryLight
                                                          .withOpacity(0.20),
                                                    ),
                                                  ),
                                                  child: Icon(
                                                    Iconsax.edit_2,
                                                    size: 17.sp,
                                                    color: AppColors.primaryLight,
                                                  ),
                                                ),
                                              ),
                                            ),

                                            SizedBox(width: 8.w),

                                            // Delete
                                            Material(
                                              color: Colors.transparent,
                                              child: InkWell(
                                                onTap: () {
                                                  showDialog(
                                                    context: context,
                                                    barrierDismissible: true,
                                                    builder: (dialogContext) {
                                                      final bool isDark =
                                                          Theme.of(dialogContext).brightness == Brightness.dark;

                                                      return AlertDialog(
                                                        backgroundColor: isDark
                                                            ? AppColors.darkCard
                                                            : AppColors.card,
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(22.r),
                                                        ),
                                                        contentPadding: EdgeInsets.fromLTRB(
                                                          20.w,
                                                          22.h,
                                                          20.w,
                                                          18.h,
                                                        ),
                                                        content: Column(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            // Delete Icon
                                                            Container(
                                                              height: 58.h,
                                                              width: 58.w,
                                                              decoration: BoxDecoration(
                                                                color: AppColors.error.withOpacity(0.10),
                                                                shape: BoxShape.circle,
                                                                border: Border.all(
                                                                  color: AppColors.errorLight.withOpacity(0.20),
                                                                ),
                                                              ),
                                                              child: Icon(
                                                                Iconsax.trash,
                                                                color: AppColors.errorLight,
                                                                size: 26.sp,
                                                              ),
                                                            ),

                                                            SizedBox(height: 16.h),

                                                            // Title
                                                            Text(
                                                              'Delete Vendor?',
                                                              textAlign: TextAlign.center,
                                                              style: TextStyle(
                                                                fontSize: 18.sp,
                                                                fontWeight: FontWeight.w700,
                                                                color: isDark
                                                                    ? AppColors.darkForeground
                                                                    : AppColors.foreground,
                                                              ),
                                                            ),

                                                            SizedBox(height: 8.h),

                                                            // Description
                                                            Text(
                                                              'Are you sure you want to delete this customer? '
                                                                  'This action cannot be undone.',
                                                              textAlign: TextAlign.center,
                                                              style: TextStyle(
                                                                fontSize: 12.5.sp,
                                                                height: 1.5,
                                                                color: isDark
                                                                    ? AppColors.darkMutedForeground
                                                                    : AppColors.mutedForeground,
                                                              ),
                                                            ),

                                                            SizedBox(height: 22.h),

                                                            // Buttons
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child: SizedBox(
                                                                    height: 44.h,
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
                                                                          BorderRadius.circular(12.r),
                                                                        ),
                                                                      ),
                                                                      child: Text(
                                                                        'Cancel',
                                                                        style: TextStyle(
                                                                          fontSize: 13.sp,
                                                                          fontWeight: FontWeight.w600,
                                                                          color: isDark
                                                                              ? AppColors.darkForeground
                                                                              : AppColors.foreground,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),

                                                                SizedBox(width: 10.w),

                                                                Expanded(
                                                                  child: SizedBox(
                                                                    height: 44.h,
                                                                    child: ElevatedButton(
                                                                      onPressed: () {
                                                                        Navigator.pop(dialogContext);

                                                                        customerVM.deleteVendorAPi(context, customerId: data.id);
                                                                      },
                                                                      style: ElevatedButton.styleFrom(
                                                                        elevation: 0,
                                                                        backgroundColor: AppColors.error,
                                                                        foregroundColor: AppColors.white,
                                                                        shape: RoundedRectangleBorder(
                                                                          borderRadius:
                                                                          BorderRadius.circular(12.r),
                                                                        ),
                                                                      ),
                                                                      child: Row(
                                                                        mainAxisAlignment:
                                                                        MainAxisAlignment.center,
                                                                        children: [
                                                                          Icon(
                                                                            Iconsax.trash,
                                                                            size: 16.sp,
                                                                          ),
                                                                          SizedBox(width: 6.w),
                                                                          Text(
                                                                            'Delete',
                                                                            style: TextStyle(
                                                                              fontSize: 13.sp,
                                                                              fontWeight: FontWeight.w700,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                                borderRadius:
                                                    BorderRadius.circular(10.r),
                                                child: Container(
                                                  height: 36.h,
                                                  width: 36.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.error
                                                        .withOpacity(0.10),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                    border: Border.all(
                                                      color: AppColors.errorLight
                                                          .withOpacity(0.20),
                                                    ),
                                                  ),
                                                  child: Icon(
                                                    Iconsax.trash,
                                                    size: 17.sp,
                                                    color: AppColors.errorLight,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
