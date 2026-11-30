
import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/helper/widget_helper.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/payment_controller.dart';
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

class PaymentScreen extends StatefulWidget {
  final bool isBack;
  const PaymentScreen({super.key,this.isBack=true});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int selectedTab = 0;

  bool matchesInvoiceType(dynamic invoice, String type) {
    final invoiceType =
    (invoice.type ?? '').toString().toLowerCase().trim();

    if (type == 'sales') {
      return invoiceType == 'sale' || invoiceType == 'sales';
    }

    if (type == 'purchase') {
      return invoiceType == 'purchase' || invoiceType == 'purchases';
    }

    return false;
  }

  Widget _buildPaymentTab({
    required String title,
    required IconData icon,
    required int index,
    required bool isDark,
  }) {
    final bool isSelected = selectedTab == index;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(30.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(12.r),
          onTap: () {
            setState(() {
              selectedTab = index;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 3.w),
            decoration: BoxDecoration(
              color: isSelected
                  ? (isDark ? AppColors.primaryDark : AppColors.primary)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: CustomText(
                text: title,
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: isSelected
                    ? Colors.white
                    : (isDark
                    ? AppColors.darkForeground
                    : AppColors.foreground),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeController>().getInvoicesAPi(context);
      context.read<PaymentController>().getPaymentAPi(context);
    });
  }
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        children: [
          CustomAppBar(title: "Payments",showBackButton: widget.isBack),
          SizedBox(height: 10.h),
          Consumer2<HomeController,PaymentController>(
              builder: (context, invoiceVM,paymentVM, _){
                final getRecentInvoice = invoiceVM.getRecentInvoice?.data ?? [];
                final getPayment = paymentVM.getPayment?.data ?? [];

                final selectedInvoices = getRecentInvoice.where((invoice) {
                  if (selectedTab == 0) {
                    return matchesInvoiceType(invoice, 'sales');
                  }
                  if (selectedTab == 1) {
                    return matchesInvoiceType(invoice, 'purchase');
                  }
                  return false;
                }).toList();

                final openInvoices = selectedInvoices.where((invoice) {
                  final double paid =
                      double.tryParse(invoice.paid?.toString() ?? "0") ?? 0;
                  final double total =
                      double.tryParse(invoice.total?.toString() ?? "0") ?? 0;
                  return total > 0 && paid < total;
                }).toList();

                final double collectedAllTime = getRecentInvoice.fold(0.0, (sum, invoice) => sum + (double.tryParse(invoice.paid?.toString() ?? "0") ?? 0));
                final double paymentsMade = getPayment.fold(0.0, (sum, payment) => sum + (double.tryParse(payment.amount?.toString() ?? "0") ?? 0));
                final int openInvoiceCount = openInvoices.length;

                return Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                      color: isDark ? AppColors.darkBackground : AppColors.background,
                      child: Column(
                        children: [
                          CustomText(
                            text: "Record collections, mark bills paid and share Razorpay links.",
                            color: isDark ? AppColors.darkMutedForeground : AppColors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: 15.h),
                          Row(
                            children: [
                              Expanded(
                                child: WidgetHelper.buildSummaryCard(
                                  height: 115.h,
                                  context: context,
                                  cardColor: isDark
                                      ? AppColors.darkCard
                                      : AppColors.card,
                                  title: 'COLLECTED (ALL-TIME)',
                                  amount: '₹${collectedAllTime.toStringAsFixed(0)}',
                                  icon: Iconsax.wallet_money,
                                  iconColor: AppColors.successLight,
                                  iconBackgroundColor:
                                  AppColors.success.withOpacity(0.16),
                                ),
                              ),

                              SizedBox(width: 14.w),

                              Expanded(
                                child: WidgetHelper.buildSummaryCard(
                                  height: 115.h,
                                  context: context,
                                  cardColor: isDark
                                      ? AppColors.darkCard
                                      : AppColors.card,
                                  title: 'PAYMENTS MADE',
                                  amount: '₹${paymentsMade.toStringAsFixed(0)}',
                                  icon: Iconsax.money_send,
                                  iconColor: AppColors.infoLight,
                                  iconBackgroundColor:
                                  AppColors.info.withOpacity(0.16),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 15.h),

                          WidgetHelper.buildSummaryCard(
                            height: 100.h,
                            context: context,
                            cardColor: isDark
                                ? AppColors.darkCard
                                : AppColors.card,
                            title: 'OPEN INVOICES',
                            amount: '$openInvoiceCount',
                            icon: Iconsax.receipt_text,
                            iconColor: AppColors.goldLight,
                            iconBackgroundColor:
                            AppColors.gold.withOpacity(0.16),
                          ),


                          SizedBox(height: 15.h),

                          Container(
                            padding: EdgeInsets.all(5.w),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkCard : AppColors.card,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: isDark
                                    ? AppColors.primaryLight.withOpacity(0.12)
                                    : AppColors.border,
                              ),
                            ),
                            child: Row(
                              children: [
                                _buildPaymentTab(
                                  title: 'Sales',
                                  icon: Iconsax.receipt_item,
                                  index: 0,
                                  isDark: isDark,
                                ),
                                SizedBox(width: 5.w),
                                _buildPaymentTab(
                                  title: 'Purchase',
                                  icon: Iconsax.shopping_bag,
                                  index: 1,
                                  isDark: isDark,
                                ),
                                SizedBox(width: 5.w),
                                _buildPaymentTab(
                                  title: 'Recent Payment',
                                  icon: Iconsax.wallet_money,
                                  index: 2,
                                  isDark: isDark,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 15.h),

                          if (selectedTab == 0 || selectedTab == 1)
                            CustomCard(
                              padding: EdgeInsets.all(16.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: selectedTab == 0 ? 'Sales Invoices' : 'Purchase Invoices',
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16.sp,
                                    color: isDark ? AppColors.darkForeground : AppColors.foreground,
                                  ),

                                  SizedBox(height: 5.h),

                                  CustomText(
                                    text:
                                    'Track pending, partial and overdue collections in one place.',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.sp,
                                    color: isDark
                                        ? AppColors.darkMutedForeground
                                        : AppColors.mutedForeground,
                                  ),

                                  SizedBox(height: 15.h),

                                  ListView.builder(
                                    itemCount: openInvoices.length,
                                    shrinkWrap: true,
                                    padding: EdgeInsets.zero,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      final getInvoice = openInvoices[index];
                                      return Padding(
                                        padding: EdgeInsets.only(bottom: index == 4 ? 0 : 12.h),
                                        child: CustomCard(
                                          padding: EdgeInsets.all(14.w),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: CustomText(
                                                      text: getInvoice.partyNameSnapshot??"",
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 15.sp,
                                                      color: isDark
                                                          ? AppColors.darkForeground
                                                          : AppColors.foreground,
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),

                                                  SizedBox(width: 8.w),

                                                  WidgetHelper.buildTypeBadge(
                                                    text: getInvoice.type ?? "",
                                                    isDark: isDark,
                                                  ),
                                                ],
                                              ),

                                              SizedBox(height: 10.h),

                                              Row(
                                                children: [
                                                  Icon(
                                                    Iconsax.receipt_2,
                                                    size: 16.sp,
                                                    color: isDark
                                                        ? AppColors.darkMutedForeground
                                                        : AppColors.mutedForeground,
                                                  ),

                                                  SizedBox(width: 6.w),

                                                  Expanded(
                                                    child: CustomText(
                                                      text: getInvoice.number??"",
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 12.5.sp,
                                                      color: isDark
                                                          ? AppColors.darkForeground
                                                          : AppColors.foreground,
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),

                                                  SizedBox(width: 10.w),

                                                  Icon(
                                                    Iconsax.calendar_1,
                                                    size: 16.sp,
                                                    color: isDark
                                                        ? AppColors.darkMutedForeground
                                                        : AppColors.mutedForeground,
                                                  ),

                                                  SizedBox(width: 5.w),

                                                  CustomText(
                                                    text: getInvoice.dueDate??"",
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: isDark
                                                        ? AppColors.darkMutedForeground
                                                        : AppColors.mutedForeground,
                                                  ),
                                                ],
                                              ),

                                              SizedBox(height: 14.h),


                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        CustomText(
                                                          text: 'Paid',
                                                          fontSize: 11.5.sp,
                                                          fontWeight: FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors.darkMutedForeground
                                                              : AppColors.mutedForeground,
                                                        ),

                                                        SizedBox(height: 3.h),
                                                        CustomText(
                                                          text:
                                                          '₹${getInvoice.paid ?? ""} of ₹${getInvoice.total ?? ""} · ${getInvoice.taxable ?? ""}%',
                                                          fontSize: 13.sp,
                                                          fontWeight: FontWeight.w700,
                                                          color: isDark
                                                              ? AppColors.darkForeground
                                                              : AppColors.foreground,
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  Container(
                                                    width: 1,
                                                    height: 38.h,
                                                    color: isDark
                                                        ? AppColors.primaryDark.withOpacity(0.12)
                                                        : AppColors.border,
                                                  ),

                                                  SizedBox(width: 16.w),

                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.end,
                                                      children: [
                                                        CustomText(
                                                          text: 'Outstanding',
                                                          fontSize: 11.5.sp,
                                                          fontWeight: FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors.darkMutedForeground
                                                              : AppColors.mutedForeground,
                                                        ),

                                                        SizedBox(height: 3.h),

                                                        CustomText(
                                                          text: '₹${getInvoice.outstanding??""}',
                                                          fontSize: 15.sp,
                                                          fontWeight: FontWeight.w800,
                                                          color: isDark
                                                              ? AppColors.darkForeground
                                                              : AppColors.foreground,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              SizedBox(height: 12.h),

                                              ClipRRect(
                                                borderRadius: BorderRadius.circular(10.r),
                                                child: LinearProgressIndicator(
                                                  value: (double.tryParse(
                                                    getInvoice.paid?.toString() ?? '0',
                                                  ) ??
                                                      0) /
                                                      (double.tryParse(
                                                        getInvoice.total?.toString() ?? '0',
                                                      ) ??
                                                          1),
                                                  minHeight: 6.h,
                                                  backgroundColor: isDark
                                                      ? AppColors.darkMuted
                                                      : AppColors.muted,
                                                  valueColor: AlwaysStoppedAnimation<Color>(
                                                    AppColors.primaryLight,
                                                  ),
                                                ),
                                              ),

                                              SizedBox(height: 12.h),

                                              Divider(height: 1, color: isDark? AppColors.primaryLight.withOpacity(0.10): AppColors.border),

                                              SizedBox(height: 10.h),

                                              Align(
                                                alignment: Alignment.centerRight,
                                                child: CustomButton(
                                                  height: 38.h,
                                                  text: 'Record Payment',
                                                  icon: Iconsax.money_recive,
                                                  onPressed: () {

                                                    showModalBottomSheet(
                                                      context: context,
                                                      isScrollControlled: true,
                                                      backgroundColor: Colors.transparent,
                                                      builder: (sheetContext) {
                                                        final bool isDark = Theme.of(sheetContext).brightness == Brightness.dark;

                                                        return SafeArea(
                                                          top: false,
                                                          child: Padding(
                                                            padding: EdgeInsets.only(
                                                                bottom: MediaQuery.of(sheetContext).viewInsets.bottom),
                                                            child: Container(
                                                              width: double.infinity,
                                                              padding: EdgeInsets.fromLTRB(
                                                                20.w,
                                                                20.h,
                                                                20.w,
                                                                20.h,
                                                              ),
                                                              decoration: BoxDecoration(
                                                                color: isDark ? AppColors.darkBackground : AppColors.background,
                                                                borderRadius: BorderRadius.vertical(
                                                                  top: Radius.circular(26.r),
                                                                ),
                                                                border: Border.all(
                                                                  color: isDark
                                                                      ? AppColors.primaryLight
                                                                      .withOpacity(0.10)
                                                                      : AppColors.border,
                                                                ),
                                                              ),
                                                              child: SingleChildScrollView(
                                                                child: Column(
                                                                  mainAxisSize: MainAxisSize.min,
                                                                  crossAxisAlignment:
                                                                  CrossAxisAlignment.start,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        Expanded(
                                                                          child: CustomText(
                                                                            text: 'Record Payment',
                                                                            fontSize: 20,
                                                                            fontWeight: FontWeight.w800,
                                                                            color: isDark ? AppColors.darkForeground : AppColors.foreground,
                                                                          ),
                                                                        ),

                                                                        InkWell(
                                                                          onTap: () {
                                                                            Navigator.pop(sheetContext);
                                                                          },
                                                                          borderRadius:
                                                                          BorderRadius.circular(10.r),
                                                                          child: Container(
                                                                            height: 36.h,
                                                                            width: 36.w,
                                                                            decoration: BoxDecoration(
                                                                              color: AppColors.primary
                                                                                  .withOpacity(0.10),
                                                                              borderRadius:
                                                                              BorderRadius.circular(10.r),
                                                                            ),
                                                                            alignment: Alignment.center,
                                                                            child: Icon(
                                                                              Iconsax.close_circle,
                                                                              size: 22.sp,
                                                                              color: isDark ? AppColors.darkMutedForeground : AppColors.mutedForeground,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),

                                                                    SizedBox(height: 22.h),


                                                                    Row(
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment.start,
                                                                      children: [
                                                                        Expanded(
                                                                          child: CustomTextField(
                                                                            controller: paymentVM.amountController,
                                                                            label: 'Amount *',
                                                                            hint: 'Enter amount',
                                                                            prefixIcon: Iconsax.money_2,
                                                                            keyboardType:
                                                                            const TextInputType.numberWithOptions(
                                                                              decimal: true,
                                                                            ),
                                                                          ),
                                                                        ),

                                                                        SizedBox(width: 12.w),
                                                                        Expanded(
                                                                          child: CustomTextField(
                                                                            controller: paymentVM.paidDateController,
                                                                            label: 'Paid On',
                                                                            hint: 'DD / MM / YYYY',
                                                                            prefixIcon: Iconsax.calendar_1,
                                                                            readOnly: true,
                                                                            onTap: () async {
                                                                              await paymentVM.selectDate(
                                                                                context,
                                                                                paymentVM.paidDateController,
                                                                              );
                                                                            },
                                                                          ),
                                                                        ),

                                                                      ],
                                                                    ),

                                                                    SizedBox(height: 14.h),

                                                                    CustomDropdown<String>(
                                                                      label: 'Method',
                                                                      hint: 'Select payment method',
                                                                      value: paymentVM.selectMethod,
                                                                      prefixIcon: Iconsax.wallet_2,
                                                                      items: const [
                                                                        DropdownMenuItem(
                                                                          value: 'bank_transfer',
                                                                          child: Text('Bank transfer'),
                                                                        ),
                                                                        DropdownMenuItem(
                                                                          value: 'upi',
                                                                          child: Text('UPI'),
                                                                        ),
                                                                        DropdownMenuItem(
                                                                          value: 'cash',
                                                                          child: Text('Cash'),
                                                                        ),
                                                                        DropdownMenuItem(
                                                                          value: 'cheque',
                                                                          child: Text('Cheque'),
                                                                        ),
                                                                        DropdownMenuItem(
                                                                          value: 'card',
                                                                          child: Text('Card'),
                                                                        ),
                                                                        DropdownMenuItem(
                                                                          value: 'razorpay',
                                                                          child: Text('Razorpay'),
                                                                        ),
                                                                        DropdownMenuItem(
                                                                          value: 'other',
                                                                          child: Text('Other'),
                                                                        ),
                                                                      ],
                                                                      onChanged: (value) {
                                                                        paymentVM.selectMethod = value;
                                                                      },
                                                                    ),
                                                                    SizedBox(height: 14.h),
                                                                    CustomTextField(
                                                                      controller: paymentVM.referenceController,
                                                                      label: 'Reference',
                                                                      hint: 'Enter reference number',
                                                                      prefixIcon: Iconsax.receipt_text,
                                                                    ),

                                                                    SizedBox(height: 14.h),

                                                                    CustomTextField(
                                                                      label: 'Notes',
                                                                      controller: paymentVM.notesController,
                                                                      hint: 'Enter payment notes',
                                                                      prefixIcon: Iconsax.note_text,
                                                                      maxLines: 3,
                                                                      minLines: 3,
                                                                    ),

                                                                    SizedBox(height: 22.h),

                                                                    Row(
                                                                      children: [
                                                                        Expanded(
                                                                          child: SizedBox(
                                                                            height: 50.h,
                                                                            child: OutlinedButton(
                                                                              onPressed: () {
                                                                                Navigator.pop(sheetContext);
                                                                              },
                                                                              style:
                                                                              OutlinedButton.styleFrom(
                                                                                foregroundColor: isDark ? AppColors.darkForeground : AppColors.foreground,
                                                                                side: BorderSide(color: isDark
                                                                                    ? AppColors.primaryLight.withOpacity(0.15)
                                                                                    : AppColors.border),
                                                                                padding:
                                                                                EdgeInsets.zero,
                                                                                shape:
                                                                                RoundedRectangleBorder(
                                                                                  borderRadius:
                                                                                  BorderRadius.circular(
                                                                                    16.r,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              child: CustomText(
                                                                                text: 'Cancel',
                                                                                fontSize: 14,
                                                                                fontWeight:
                                                                                FontWeight.w700,
                                                                                color: isDark ? AppColors.darkForeground : AppColors.foreground,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),

                                                                        SizedBox(width: 10.w),


                                                                        Expanded(
                                                                          flex: 2,
                                                                          child: SizedBox(
                                                                            height: 50.h,
                                                                            child: CustomButton(
                                                                              height: 50.h,
                                                                              text: 'Record Payment',
                                                                              icon: Iconsax.money_recive,
                                                                              onPressed: () async {
                                                                                final invoiceId = getInvoice.id;

                                                                                if (invoiceId == null) {
                                                                                  debugPrint('Invoice ID is missing');
                                                                                  return;
                                                                                }

                                                                                await paymentVM.createPaymentApi(
                                                                                  context,
                                                                                  invoiceId: invoiceId,
                                                                                );
                                                                                await context.read<HomeController>().getInvoicesAPi(context);
                                                                                await paymentVM.getPaymentAPi(context);
                                                                              },
                                                                            ),
                                                                          ),
                                                                        ),

                                                                      ],
                                                                    ),

                                                                    SizedBox(height: 4.h),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  },
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          if (selectedTab == 2) ...[

                            CustomCard(
                              padding: EdgeInsets.all(16.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'Recent payments',
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16.sp,
                                    color: isDark ? AppColors.darkForeground : AppColors.foreground,
                                  ),

                                  SizedBox(height: 15.h),

                                  ListView.builder(
                                    itemCount: getPayment.length,
                                    shrinkWrap: true,
                                    padding: EdgeInsets.zero,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      final payment=getPayment[index];
                                      return Padding(
                                        padding: EdgeInsets.only(bottom: index == 4 ? 0 : 12.h),
                                        child: CustomCard(
                                          padding: EdgeInsets.all(14.w),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              CustomText(
                                                text: payment.partyNameSnapshot??"",
                                                fontWeight: FontWeight.w700,
                                                fontSize: 15.sp,
                                                color: isDark
                                                    ? AppColors.darkForeground
                                                    : AppColors.foreground,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),

                                              SizedBox(height: 10.h),

                                              CustomText(
                                                text: '${payment.invoiceNumber??""} · ${payment.createdAt??""} · ${payment.method??""}',
                                                fontSize: 11.5.sp,
                                                fontWeight: FontWeight.w500,
                                                color: isDark
                                                    ? AppColors.darkMutedForeground
                                                    : AppColors.mutedForeground,
                                              ),
                                              SizedBox(height: 10.h),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  CustomText(
                                                    text: "₹${payment.amount??""}",
                                                    fontSize: 18.sp,
                                                    fontWeight: FontWeight.w600,
                                                    color: isDark
                                                        ? AppColors.darkForeground
                                                        : AppColors.foreground,
                                                  ),

                                                  SizedBox(width: 10.w),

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
                                                                    'Delete Payment?',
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
                                                                            onPressed: () async {
                                                                              Navigator.pop(dialogContext);
                                                                              await paymentVM.deletePaymetAPi(context, customerId: payment.id);
                                                                              await paymentVM.getPaymentAPi(context);
                                                                            },
                                                                            style: ElevatedButton.styleFrom(
                                                                              elevation: 0,
                                                                              backgroundColor: AppColors.error,
                                                                              foregroundColor: AppColors.white,
                                                                              shape: RoundedRectangleBorder(
                                                                                borderRadius: BorderRadius.circular(12.r),
                                                                              ),
                                                                            ),
                                                                            child: Row(
                                                                              mainAxisAlignment: MainAxisAlignment.center,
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
                                                      borderRadius: BorderRadius.circular(10.r),
                                                      child: Container(
                                                        height: 36.h,
                                                        width: 36.w,
                                                        decoration: BoxDecoration(
                                                          color: AppColors.error.withOpacity(0.10),
                                                          borderRadius: BorderRadius.circular(10.r),
                                                          border: Border.all(
                                                            color: AppColors.errorLight.withOpacity(0.25),
                                                          ),
                                                        ),
                                                        child: Icon(
                                                          Iconsax.trash,
                                                          size: 18.sp,
                                                          color: AppColors.errorLight,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )

                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );}
          )
        ],
      ),
    );
  }
}

