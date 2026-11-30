import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/vendor_controller.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_dropdown.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

import '../data/model/get_vendor_model.dart';

class NewVendorScreen extends StatefulWidget {
  final String? vendorId;

  const NewVendorScreen({
    super.key,
    this.vendorId,
  });

  @override
  State<NewVendorScreen> createState() => _NewVendorScreenState();
}

class _NewVendorScreenState extends State<NewVendorScreen> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final vendorVM = context.read<VendorController>();

      if (widget.vendorId != null && widget.vendorId!.trim().isNotEmpty) {
        final vendorList = vendorVM.getVendor?.data ?? [];

        Data? vendor;

        for (final item in vendorList) {
          if (item.id == widget.vendorId) {
            vendor = item;
            break;
          }
        }

        if (vendor != null) {
          vendorVM.setCustomerData(vendor);
        }
      } else {
        vendorVM.setCustomerData(Data());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final vendorVM = context.watch<VendorController>();

    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final bool isEdit = widget.vendorId != null && widget.vendorId!.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.background,

      body: Column(
        children: [

          CustomAppBar(
            title: isEdit ? 'Edit Vendor' : 'New Vendor'),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),

              padding: EdgeInsets.fromLTRB(
                16.w,
                12.h,
                16.w,
                30.h,
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // ====================================================
                  // NAME
                  // ====================================================

                  CustomTextField(
                    controller:
                    vendorVM.nameController,
                    label: 'Name *',
                    hint: 'Enter vendor name',
                    prefixIcon: Iconsax.user,
                  ),

                  SizedBox(height: 18.h),

                  // ====================================================
                  // GSTIN + STATE
                  // ====================================================

                  Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Expanded(
                        child: CustomTextField(
                          controller:
                          vendorVM.gstinController,
                          label: 'GSTIN',
                          hint: 'Enter GSTIN',
                          prefixIcon:
                          Iconsax.receipt_2,
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: CustomDropdown<String>(
                          label: 'State',
                          hint: 'Select state',
                          prefixIcon:
                          Iconsax.location,
                          value:
                          vendorVM.selectState,

                          items: vendorVM.indianStates
                              .map(
                                (state) =>
                                DropdownMenuItem<String>(
                                  value: state,
                                  child: Text(state),
                                ),
                          )
                              .toList(),

                          onChanged: (value) {
                            vendorVM.selectState =
                                value;

                            vendorVM.notifyListeners();
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 18.h),

                  // ====================================================
                  // CONTACT + MOBILE
                  // ====================================================

                  Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Expanded(
                        child: CustomTextField(
                          controller:
                          vendorVM.contactController,
                          label: 'Contact Person',
                          hint:
                          'Enter contact person',
                          prefixIcon:
                          Iconsax.profile_2user,
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: CustomTextField(
                          controller:
                          vendorVM.mobileController,
                          label: 'Mobile',
                          hint:
                          'Enter mobile number',
                          prefixIcon:
                          Iconsax.call,
                          keyboardType:
                          TextInputType.phone,
                          maxLength: 10,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 18.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller:
                          vendorVM.emailController,
                          label: 'Email',
                          hint:
                          'Enter email address',
                          prefixIcon:
                          Iconsax.sms,
                          keyboardType:
                          TextInputType.emailAddress,
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: CustomTextField(
                          controller:
                          vendorVM.creditPeriodController,
                          label:
                          'Credit Period (Days)',
                          hint: '30',
                          prefixIcon:
                          Iconsax.timer_1,
                          keyboardType:
                          TextInputType.number,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 18.h),

                  CustomTextField(
                    controller: vendorVM.openingBalanceController,
                    label: 'Opening Balance (₹)',
                    hint: '0.00',
                    prefixIcon: Iconsax.wallet_3,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                  ),

                  SizedBox(height: 22.h),

                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkCard
                          : AppColors.card,
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: vendorVM.rcmApplicable
                            ? AppColors.primaryLight.withOpacity(0.35)
                            : isDark
                            ? AppColors.darkGreyDark
                            : AppColors.border,
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(
                            isDark ? 0.12 : 0.04,
                          ),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        // ============================================================
                        // TOP ROW
                        // ============================================================

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            // ICON
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              height: 46.h,
                              width: 46.w,
                              decoration: BoxDecoration(
                                color: vendorVM.rcmApplicable
                                    ? AppColors.primary.withOpacity(0.14)
                                    : AppColors.gold.withOpacity(0.10),

                                borderRadius: BorderRadius.circular(14.r),

                                border: Border.all(
                                  color: vendorVM.rcmApplicable
                                      ? AppColors.primaryLight.withOpacity(0.25)
                                      : AppColors.gold.withOpacity(0.18),
                                ),
                              ),

                              child: Icon(
                                Iconsax.receipt_text,
                                size: 21.sp,
                                color: vendorVM.rcmApplicable
                                    ? AppColors.primaryLight
                                    : AppColors.gold,
                              ),
                            ),

                            SizedBox(width: 13.w),

                            // ========================================================
                            // TITLE + DESCRIPTION
                            // ========================================================

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    'Reverse Charge (RCM)',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14.5.sp,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? AppColors.darkForeground
                                          : AppColors.foreground,
                                    ),
                                  ),

                                  SizedBox(height: 4.h),

                                  Row(
                                    children: [

                                      Container(
                                        height: 6.h,
                                        width: 6.w,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: vendorVM.rcmApplicable
                                              ? AppColors.successLight
                                              : AppColors.grey,
                                        ),
                                      ),

                                      SizedBox(width: 6.w),

                                      Expanded(
                                        child: Text(
                                          vendorVM.rcmApplicable
                                              ? 'RCM is applicable'
                                              : 'RCM is not applicable',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 11.5.sp,
                                            fontWeight: FontWeight.w500,
                                            color: vendorVM.rcmApplicable
                                                ? AppColors.successLight
                                                : isDark
                                                ? AppColors.darkMutedForeground
                                                : AppColors.mutedForeground,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 8.w),

                            // ========================================================
                            // SWITCH
                            // ========================================================

                            Transform.scale(
                              scale: 0.88,
                              child: Switch.adaptive(
                                value: vendorVM.rcmApplicable,

                                activeColor: AppColors.white,

                                activeTrackColor:
                                AppColors.primaryLight,

                                inactiveThumbColor:
                                isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.white,

                                inactiveTrackColor:
                                isDark
                                    ? AppColors.darkGreyDark
                                    : AppColors.greyLight,

                                onChanged: (value) {
                                  vendorVM.setRcmApplicable(value);
                                },
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 14.h),

                        // ============================================================
                        // DIVIDER
                        // ============================================================

                        Divider(
                          height: 1,
                          thickness: 0.7,
                          color: isDark
                              ? AppColors.darkGreyDark
                              : AppColors.border,
                        ),

                        SizedBox(height: 13.h),

                        // ============================================================
                        // BOTTOM INFORMATION
                        // ============================================================

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Icon(
                              Iconsax.info_circle,
                              size: 15.sp,
                              color: isDark
                                  ? AppColors.darkMutedForeground
                                  : AppColors.mutedForeground,
                            ),

                            SizedBox(width: 7.w),

                            Expanded(
                              child: Text(
                                'Auto-adds the RCM declaration on purchase invoices.',
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  height: 1.4,
                                  fontWeight: FontWeight.w500,
                                  color: isDark
                                      ? AppColors.darkMutedForeground
                                      : AppColors.mutedForeground,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20.h),
                  Text(
                    'Notes',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? AppColors.darkForeground
                          : AppColors.foreground,
                    ),
                  ),

                  SizedBox(height: 8.h),
                  CustomTextField(
                    controller:
                    vendorVM.notesController,
                    hint: 'Enter notes or additional information',
                    maxLines: 5,
                    minLines: 5,
                  ),

                  SizedBox(height: 28.h),
                  CustomButton(
                    isLoading:
                    vendorVM.isLoading,

                    text: isEdit ? "Update Vendor" : "Save Vendor",
                    icon: isEdit ? Iconsax.edit_2 : Iconsax.tick_circle,
                    onPressed: () {
                      vendorVM.vendorApi(
                        context,
                        vendorId: widget.vendorId,
                      );
                    },
                  ),

                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
