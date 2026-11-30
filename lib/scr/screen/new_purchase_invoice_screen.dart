import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/invoice_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/vendor_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/extractModel.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_dropdown.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class NewPurchaseInvoiceScreen extends StatefulWidget {
  final String invoiceType;
  final extractModel? extractedData;

  const NewPurchaseInvoiceScreen({
    super.key,
    required this.invoiceType,
    this.extractedData,
  });

  @override
  State<NewPurchaseInvoiceScreen> createState() =>
      _NewPurchaseInvoiceScreenState();
}

class _NewPurchaseInvoiceScreenState extends State<NewPurchaseInvoiceScreen> {
  String? selectedVendor;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final invoiceVM = context.read<InvoiceController>();

      // ==========================================
      // CUSTOMER / VENDOR API
      // ==========================================

      if (widget.invoiceType == 'sales') {
        await invoiceVM.getCustomerApi(context);
      } else {
        await context
            .read<VendorController>()
            .getVendorApi(context);
      }

      // ==========================================
      // SET EXTRACTED DATA
      // ==========================================

      if (widget.extractedData != null) {
        invoiceVM.setExtractedInvoiceData(
          widget.extractedData!,
        );

        final matchedPartyId = widget.extractedData?.data?.matchedPartyId;

        final matchedPartyKind = widget.extractedData?.data?.matchedPartyKind;

        if (matchedPartyId != null && matchedPartyId.isNotEmpty) {
          if (widget.invoiceType == 'sales' && matchedPartyKind == 'customer') {
            invoiceVM.updateCustomer(matchedPartyId);
          }

          if (widget.invoiceType == 'purchase' &&
              matchedPartyKind == 'vendor') {
            setState(() {
              selectedVendor = matchedPartyId;
            });
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final invoiceVM = context.watch<InvoiceController>();
    final vendorVM = context.watch<VendorController>();

    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final vendors = vendorVM.getVendor?.data ?? [];

    return Scaffold(
      // Keyboard open hone par body resize hogi, fields keyboard ke peeche nahi rahengi.
      resizeToAvoidBottomInset: true,
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,

      body: Column(
        children: [
          // =====================================================
          // APP BAR
          // =====================================================
          CustomAppBar(
            title: widget.invoiceType == 'sales'
                ? 'Sales Invoice'
                : 'Purchase Invoice',
          ),

          SizedBox(height: 10.h),

          // =====================================================
          // BODY
          // =====================================================
          Expanded(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                10.w,
                10.h,
                10.w,
                20.h + MediaQuery.of(context).viewInsets.bottom,
              ),

              child: Column(
                children: [
                  // =================================================
                  // INVOICE NUMBER + TYPE
                  // =================================================
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: invoiceVM.invoiceNumberController,
                          label: 'Invoice Number *',
                          hint: 'e.g. SI-0003',
                          prefixIcon: Iconsax.receipt_2,
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: CustomTextField(
                          label: 'Type',
                          hint: widget.invoiceType == 'sales'
                              ? 'Sales Invoice'
                              : 'Purchase Invoice',
                          prefixIcon: Iconsax.document_text,
                          readOnly: true,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10.h),

                  if (widget.invoiceType == 'sales')
                    CustomDropdown<String>(
                      label: 'Customer *',
                      hint: 'Select Customer',
                      prefixIcon: Iconsax.profile_2user,

                      value:
                      invoiceVM.customers.any(
                            (customer) =>
                        customer.id.toString() ==
                            invoiceVM.selectedCustomer,
                      )
                          ? invoiceVM.selectedCustomer
                          : null,

                      items: invoiceVM.customers.map<DropdownMenuItem<String>>((
                          customer,
                          ) {
                        return DropdownMenuItem<String>(
                          value: customer.id.toString(),
                          child: Text(
                            '${customer.name} - ${customer.state}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),

                      onChanged: (value) {
                        invoiceVM.updateCustomer(value);
                      },
                    )
                  else
                    CustomDropdown<String>(
                      label: 'Vendor *',
                      hint: 'Select Vendor',
                      prefixIcon: Iconsax.profile_2user,

                      value:
                      vendors.any(
                            (vendor) => vendor.id.toString() == selectedVendor,
                      )
                          ? selectedVendor
                          : null,

                      items: vendors.map<DropdownMenuItem<String>>((vendor) {
                        return DropdownMenuItem<String>(
                          value: vendor.id.toString(),
                          child: Text(
                            '${vendor.name} - ${vendor.state}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),

                      onChanged: (value) {
                        setState(() {
                          selectedVendor = value;
                        });
                      },
                    ),

                  SizedBox(height: 10.h),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: invoiceVM.invoiceDateController,
                          label: 'Invoice Date',
                          hint: 'YYYY-MM-DD',
                          prefixIcon: Iconsax.calendar_1,
                          readOnly: true,

                          onTap: () {
                            invoiceVM.selectDate(
                              context,
                              invoiceVM.invoiceDateController,
                            );
                          },
                        ),
                      ),

                      SizedBox(width: 10.w),

                      Expanded(
                        child: CustomTextField(
                          controller: invoiceVM.dueDateController,
                          label: 'Due Date',
                          hint: 'YYYY-MM-DD',
                          prefixIcon: Iconsax.calendar_2,
                          readOnly: true,

                          onTap: () {
                            invoiceVM.selectDate(
                              context,
                              invoiceVM.dueDateController,
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10.h),

                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: 'Taxable',
                          hint: 'Taxable amount',
                          prefixIcon: Iconsax.money_2,
                          keyboardType: TextInputType.number,
                          controller: TextEditingController(
                            text: invoiceVM.totalTaxable.toStringAsFixed(2),
                          ),
                          readOnly: true,
                        ),
                      ),

                      SizedBox(width: 10.w),

                      Expanded(
                        child: CustomTextField(
                          label: 'CGST',
                          hint: 'CGST amount',
                          prefixIcon: Iconsax.percentage_square,
                          keyboardType: TextInputType.number,
                          controller: TextEditingController(
                            text: invoiceVM.totalCGST.toStringAsFixed(2),
                          ),
                          readOnly: true,

                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10.h),

                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: 'SGST',
                          hint: 'SGST amount',
                          prefixIcon: Iconsax.percentage_square,
                          keyboardType: TextInputType.number,
                          controller: TextEditingController(
                            text: invoiceVM.totalSGST.toStringAsFixed(2),
                          ),
                          readOnly: true,
                        ),
                      ),

                      SizedBox(width: 10.w),

                      Expanded(
                        child: CustomTextField(
                          label: 'IGST',
                          hint: 'IGST amount',
                          prefixIcon: Iconsax.percentage_square,
                          keyboardType: TextInputType.number,
                          controller: TextEditingController(
                            text: invoiceVM.totalIGST.toStringAsFixed(2),
                          ),
                          readOnly: true,
                        ),
                      ),
                    ],
                  ),


                  SizedBox(height: 15.h),
                  CustomCard(
                    child: Row(
                      children: [
                        Icon(
                          Iconsax.money_2,
                          size: 20.sp,
                          color: AppColors.primaryLight,
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomText(
                            text:
                            'Total: ₹ ${invoiceVM.grandTotal.toStringAsFixed(2)}',
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.darkMutedForeground
                                : AppColors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10.h),
                  CustomTextField(
                    controller: invoiceVM.notesController,
                    label: 'Notes',
                    hint: 'Enter invoice notes',
                    maxLines: 3,
                    minLines: 3,
                  ),

                  SizedBox(height: 20.h),

                  CustomButton(
                    height: 40.h,
                    text: invoiceVM.isLoading ? 'Saving...' : 'Save Invoice',

                    onPressed: invoiceVM.isLoading ? null : () {
                      if (widget.invoiceType == 'sales') {
                        invoiceVM.saveInvoice(
                          context,
                          partyId: invoiceVM.selectedCustomer,
                          invoiceType: 'sales',
                        );
                        return;
                      }

                      invoiceVM.saveInvoice(
                        context,
                        partyId: selectedVendor,
                        invoiceType: 'purchase',
                      );
                    },
                  ),

                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

