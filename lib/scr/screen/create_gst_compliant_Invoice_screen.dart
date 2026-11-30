import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/invoice_controller.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_dropdown.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class CreateGstCompliantInvoiceScreen extends StatefulWidget {
  const CreateGstCompliantInvoiceScreen({super.key});

  @override
  State<CreateGstCompliantInvoiceScreen> createState() => _CreateGstCompliantInvoiceScreenState();
}

class _CreateGstCompliantInvoiceScreenState extends State<CreateGstCompliantInvoiceScreen> {
  final List<Map<String, TextEditingController>> lineItems = [];

  @override
  void initState() {
    super.initState();
    _addLineItem(notify: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final invoiceVM = context.read<InvoiceController>();
      if (invoiceVM.lineItems.isNotEmpty) {
        lineItems[0] = invoiceVM.lineItems[0];
      }
      invoiceVM.getCustomerApi(context);
    });
  }

  void _addLineItem({bool notify = true}) {
    final Map<String, TextEditingController> item = {
      'description': TextEditingController(),
      'hsn': TextEditingController(),
      'qty': TextEditingController(text: '1'),
      'rate': TextEditingController(text: '0'),
      'gst': TextEditingController(text: '18'),
    };

    if (notify) {
      setState(() {
        lineItems.add(item);
      });
    } else {
      lineItems.add(item);
    }

    // Controller ke calculation wale lineItems ko bhi same data do
    final invoiceVM = context.read<InvoiceController>();

    if (invoiceVM.lineItems.length < lineItems.length) {
      invoiceVM.lineItems.add(item);
    }

    invoiceVM.refreshCalculations();
  }

  void _removeLineItem(int index) {
    // At least one row should remain.
    if (lineItems.length <= 1) {
      return;
    }

    final item = lineItems[index];

    for (final controller in item.values) {
      controller.dispose();
    }

    setState(() {
      lineItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final invoiceVM = context.watch<InvoiceController>();
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    // final Color cardColor = isDark ? AppColors.darkCard : AppColors.card;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomAppBar(title: 'Create GST-Compliant Sales Invoice'),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 30.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Select a customer to determine the tax scheme.',
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppColors.darkMutedForeground : AppColors.mutedForeground,
                  ),

                  SizedBox(height: 18.h),
                  CustomTextField(
                    controller: invoiceVM.invoiceNumberController,
                    label: 'Invoice Number *',
                    hint: 'e.g. SI-0003',
                    prefixIcon: Iconsax.receipt_2,
                  ),
                  SizedBox(height: 12.h),

                  CustomDropdown<String>(
                    label: 'Customer *',
                    hint: 'Select Customer',
                    prefixIcon: Iconsax.profile_2user,
                    value: invoiceVM.customers.any((customer) =>
                      customer.id.toString() == invoiceVM.selectedCustomer,
                    ) ? invoiceVM.selectedCustomer : null,
                    items: invoiceVM.customers.map<DropdownMenuItem<String>>((customer) {
                        return DropdownMenuItem<String>(
                          value: customer.id.toString(),
                          child: Text('${customer.name} - ${customer.state}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      },
                    ).toList(),
                    onChanged: (value) {
                      invoiceVM.updateCustomer(value);
                    },
                  ),

                  SizedBox(height: 12.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: invoiceVM.invoiceDateController,
                          label: 'Invoice Date',
                          hint: 'DD / MM / YYYY',
                          prefixIcon: Iconsax.calendar_1,
                          readOnly: true,
                          onTap: () {
                            invoiceVM.selectDate(
                              context,
                              invoiceVM. invoiceDateController,
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: CustomTextField(
                          controller:invoiceVM.dueDateController,
                          label: 'Due Date',
                          hint: 'DD / MM / YYYY',
                          prefixIcon: Iconsax.calendar_2,
                          readOnly: true,
                          onTap: () {
                            invoiceVM.selectDate(
                              context,
                              invoiceVM. dueDateController,
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12.h),
                  Container(
                    width: double.infinity,
                    constraints: BoxConstraints(minHeight: 70.h),
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkBackground.withOpacity(0.30) : AppColors.card,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color:  isDark ? AppColors.primaryLight.withOpacity(0.12) : AppColors.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Iconsax.profile_2user,
                          size: 18.sp,
                          color: isDark ? AppColors.darkMutedForeground : AppColors.mutedForeground,
                        ),

                        SizedBox(width: 10.w),

                        Expanded(
                          child: CustomText(
                            text: invoiceVM.selectedCustomer == null
                                ? 'Bill-to details will show here once you pick a customer.'
                                : 'Bill-to details for ${invoiceVM.selectedCustomer!.toUpperCase()}',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: isDark
                                ? AppColors.darkMutedForeground
                                : AppColors.mutedForeground,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 18.h),

                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : AppColors.card,
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: isDark
                            ? AppColors.primaryLight.withOpacity(0.12)
                            : AppColors.border,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18.r),
                      child: Column(
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SizedBox(
                              width: 880.w,
                              child: _buildScrollableLineItemsTable(
                                isDark: isDark,
                                titleColor: isDark
                                    ? AppColors.darkForeground
                                    : AppColors.foreground,
                                mutedColor: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                                borderColor: isDark
                                    ? AppColors.primaryLight.withOpacity(0.12)
                                    : AppColors.border,
                              ),
                            ),
                          ),

                          _buildAddLineAndTotals(
                            invoiceVM: invoiceVM,
                            titleColor: isDark
                                ? AppColors.darkForeground
                                : AppColors.foreground,
                            mutedColor: isDark
                                ? AppColors.darkMutedForeground
                                : AppColors.mutedForeground,
                            borderColor: isDark
                                ? AppColors.primaryLight.withOpacity(0.12)
                                : AppColors.border,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 18.h),

                  CustomText(
                    text: 'Notes / Terms',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? AppColors.darkForeground
                        : AppColors.foreground,
                  ),

                  SizedBox(height: 8.h),

                  CustomTextField(
                    controller: invoiceVM.notesController,
                    hint: 'Add notes, terms or payment instructions...',
                    maxLines: 4,
                    minLines: 4,
                  ),

                  SizedBox(height: 18.h),

                  SafeArea(
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: Size(double.infinity, 52.h),
                              foregroundColor: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                              side: BorderSide(color:  isDark ? AppColors.primaryLight.withOpacity(0.12) : AppColors.border),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
                            ),
                            child: CustomText(
                              text: 'Cancel',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                            ),
                          ),
                        ),
                    
                        SizedBox(width: 10.w),
                        Expanded(
                          flex: 2,
                          child: CustomButton(
                            isLoading: invoiceVM.isLoading,
                            text: "Save Invoice",onPressed: (){
                            invoiceVM.saveInvoice(context,partyId:invoiceVM.selectedCustomer,
                              invoiceType: 'purchase',).then((value) {
                              context.read<HomeController>().getInvoicesAPi(context);
                            },);
                          },),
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
    );
  }

  Widget _buildScrollableLineItemsTable({
    required bool isDark,
    required Color titleColor,
    required Color mutedColor,
    required Color borderColor,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 46.h,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.darkSecondary.withOpacity(0.55)
                : AppColors.muted,
          ),
          child: Row(
            children: [
              _tableHeaderCell('#', 35.w, mutedColor),

              _tableHeaderCell('DESCRIPTION', 250.w, mutedColor),

              _tableHeaderCell('HSN/SAC', 100.w, mutedColor),

              _tableHeaderCell('QTY', 70.w, mutedColor),

              _tableHeaderCell('RATE', 110.w, mutedColor),

              _tableHeaderCell('GST %', 90.w, mutedColor),

              _tableHeaderCell('AMOUNT', 110.w, mutedColor),

              SizedBox(width: 30.w),
            ],
          ),
        ),

        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: lineItems.length,
          itemBuilder: (context, index) {
            final item = lineItems[index];

            return Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),

              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: borderColor, width: 1),
                ),
              ),

              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 35.w,
                    child: CustomText(
                      text: '${index + 1}',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                    ),
                  ),

                  SizedBox(
                    width: 250.w,
                    height: 46.h,
                    child: CustomTextField(
                      controller: item['description'],
                      hint: 'Service or goods description',
                      compact: true,
                    ),
                  ),

                  SizedBox(width: 8.w),

                  SizedBox(
                    width: 100.w,
                    height: 46.h,
                    child: CustomTextField(
                      controller: item['hsn'],
                      hint: 'HSN',
                      compact: true,
                    ),
                  ),

                  SizedBox(width: 8.w),
                  SizedBox(
                    width: 70.w,
                    height: 46.h,
                    child: CustomTextField(
                      controller: item['qty'],
                      hint: '1',
                      compact: true,
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        context.read<InvoiceController>().refreshCalculations();
                      },
                    ),
                  ),

                  SizedBox(width: 8.w),

                  SizedBox(
                    width: 110.w,
                    height: 46.h,
                    child: CustomTextField(
                      controller: item['rate'],
                      hint: '0',
                      compact: true,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (value) {
                        context.read<InvoiceController>().refreshCalculations();
                      },
                    ),
                  ),
                  SizedBox(width: 8.w),

                  SizedBox(
                    width: 90.w,
                    height: 46.h,
                    child: CustomTextField(
                      controller: item['gst'],
                      hint: '18',
                      compact: true,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (value) {
                        context.read<InvoiceController>().refreshCalculations();
                      },
                    ),
                  ),

                  SizedBox(width: 10.w),
                  SizedBox(
                    width: 110.w,
                    child: CustomText(
                      text: ((double.tryParse(item['qty']!.text) ?? 0) * (double.tryParse(item['rate']!.text) ?? 0)
                      ).toStringAsFixed(2),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: titleColor,
                      textAlign: TextAlign.end,
                    ),
                  ),

                  SizedBox(width: 8.w),

                  SizedBox(
                    width: 30.w,
                    child: InkWell(
                      onTap: () {
                        _removeLineItem(index);
                      },
                      borderRadius: BorderRadius.circular(8.r),
                      child: Padding(
                        padding: EdgeInsets.all(4.w),
                        child: Icon(
                          Iconsax.trash,
                          size: 18.sp,
                          color: lineItems.length == 1
                              ? mutedColor.withOpacity(0.35)
                              : mutedColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildAddLineAndTotals({
    required InvoiceController invoiceVM,
    required Color titleColor,
    required Color mutedColor,
    required Color borderColor,
  }) {
    return Padding(
      padding: EdgeInsets.all(14.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.topLeft,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _addLineItem,
                  borderRadius: BorderRadius.circular(12.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 10.h,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Iconsax.add,
                          size: 20.sp,
                          color: titleColor,
                        ),

                        SizedBox(width: 8.w),

                        CustomText(
                          text: 'Add Line',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: titleColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 220.w,
            child: Column(
              children: [
                _buildTotalRow(
                  label: 'Taxable',
                  value: invoiceVM.totalTaxable.toStringAsFixed(2),
                  labelColor: mutedColor,
                  valueColor: titleColor,
                ),

                _buildTotalRow(
                  label: 'CGST',
                  value: invoiceVM.totalCGST.toStringAsFixed(2),
                  labelColor: mutedColor,
                  valueColor: titleColor,
                ),

                _buildTotalRow(
                  label: 'SGST',
                  value: invoiceVM.totalSGST.toStringAsFixed(2),
                  labelColor: mutedColor,
                  valueColor: titleColor,
                ),

                Divider(color: borderColor),

                _buildTotalRow(
                  label: 'Grand total',
                  value: '₹ ${invoiceVM.grandTotal.toStringAsFixed(2)}',
                  labelColor: titleColor,
                  valueColor: AppColors.primaryLight,
                  bold: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableHeaderCell(String text, double width, Color color) {
    return SizedBox(
      width: width,
      child: CustomText(
        text: text,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: color,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  // ================================================================
  // TOTAL ROW
  // ================================================================

  Widget _buildTotalRow({
    required String label,
    required String value,
    required Color labelColor,
    required Color valueColor,
    bool bold = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.h),
      child: Row(
        children: [
          Expanded(
            child: CustomText(
              text: label,
              fontSize: bold ? 14 : 12.5,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
              color: labelColor,
            ),
          ),

          CustomText(
            text: value,
            fontSize: bold ? 14 : 12.5,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
            color: valueColor,
          ),
        ],
      ),
    );
  }
}
