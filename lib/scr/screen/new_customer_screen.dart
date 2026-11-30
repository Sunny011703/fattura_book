import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/customer_controller.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_dropdown.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

import '../data/model/get_customer_model.dart';

class NewCustomerScreen extends StatefulWidget {
  final String? customerId;

  const NewCustomerScreen({super.key, this.customerId});

  @override
  State<NewCustomerScreen> createState() => _NewCustomerScreenState();
}

class _NewCustomerScreenState extends State<NewCustomerScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final customerVM = context.read<CustomerController>();
      if (widget.customerId != null && widget.customerId!.trim().isNotEmpty) {
        final customerList = customerVM.getCustomer?.data ?? [];
        Data? customer;

        for (final item in customerList) {
          if (item.id == widget.customerId) {
            customer = item;
            break;
          }
        }

        if (customer != null) {
          customerVM.setCustomerData(customer);
        }
      } else {
        customerVM.setCustomerData(Data());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final customerVM = context.watch<CustomerController>();

    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final bool isEdit =
        widget.customerId != null && widget.customerId!.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        children: [
          CustomAppBar(title: isEdit ? 'Edit Customer' : 'New Customer'),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextField(
                    controller: customerVM.nameController,
                    label: 'Name *',
                    hint: 'Enter customer name',
                    prefixIcon: Iconsax.user,
                  ),

                  SizedBox(height: 14.h),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: customerVM.gstinController,
                          label: 'GSTIN',
                          hint: 'Enter GSTIN',
                          prefixIcon: Iconsax.receipt_2,
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: CustomDropdown<String>(
                          label: 'State',
                          hint: 'Select state',
                          prefixIcon: Iconsax.location,
                          value: customerVM.selectState,
                          items: customerVM.indianStates.map((state) {
                            return DropdownMenuItem<String>(
                              value: state,
                              child: Text(state),
                            );
                          }).toList(),
                          onChanged: (value) {
                            customerVM.selectState = value;
                            customerVM.notifyListeners();
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: customerVM.contactController,
                          label: 'Contact Person',
                          hint: 'Enter contact person',
                          prefixIcon: Iconsax.profile_2user,
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: CustomTextField(
                          controller: customerVM.mobileController,
                          label: 'Mobile',
                          hint: 'Enter mobile number',
                          prefixIcon: Iconsax.call,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: customerVM.emailController,
                          label: 'Email',
                          hint: 'Enter email address',
                          prefixIcon: Iconsax.sms,
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: CustomTextField(
                          controller: customerVM.creditPeriodController,
                          label: 'Credit Period (Days)',
                          hint: '30',
                          prefixIcon: Iconsax.timer_1,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  CustomTextField(
                    controller: customerVM.openingBalanceController,
                    label: 'Opening Balance (₹)',
                    hint: '0.00',
                    prefixIcon: Iconsax.wallet_3,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                  ),

                  SizedBox(height: 14.h),

                  CustomTextField(
                    controller: customerVM.notesController,
                    label: 'Notes',
                    hint: 'Enter notes or additional information',
                    maxLines: 4,
                    minLines: 4,
                  ),

                  SizedBox(height: 50.h),

                  CustomButton(
                    isLoading: customerVM.isLoading,
                    text: isEdit ? "Update" : "Save",
                    icon: isEdit ? Iconsax.edit_2 : Iconsax.tick_circle,
                    onPressed: () {
                      customerVM.customerApi(
                        context,
                        userId: widget.customerId,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
