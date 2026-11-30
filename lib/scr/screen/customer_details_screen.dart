import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/helper/widget_helper.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/customer_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/invoice_controller.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class CustomerDetailsScreen extends StatefulWidget {
  final String? customerId;

  const CustomerDetailsScreen({super.key, required this.customerId});

  @override
  State<CustomerDetailsScreen> createState() => _CustomerDetailsScreenState();
}

class _CustomerDetailsScreenState extends State<CustomerDetailsScreen> {
  String? _downloadingInvoiceId;

  Future<void> _openInvoicePdf(String? invoiceId) async {
    if (_downloadingInvoiceId != null) return;
    if (invoiceId == null || invoiceId.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invoice ID is missing. Please refresh and retry.'),
        ),
      );
      return;
    }
    setState(() => _downloadingInvoiceId = invoiceId);
    try {
      final detail = await context.read<HomeController>().getInvoiceDetailApi(
        context,
        invoiceId: invoiceId,
      );
      if (!mounted) return;
      if (detail?.success != true || detail?.data?.invoice == null) {
        throw Exception('Unable to load invoice details. Please retry.');
      }
      await context.read<InvoiceController>().downloadInvoicePdf(
        context,
        detail!,
      );
    } catch (error, stack) {
      debugPrint('CUSTOMER INVOICE PDF ERROR => $error\n$stack');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('PDF open failed: $error')));
    } finally {
      if (mounted) setState(() => _downloadingInvoiceId = null);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CustomerController>().getCustomerDetailsApi(
        customerId: widget.customerId,
        context,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Consumer2<CustomerController, HomeController>(
        builder: (context, consumerVM, invoiceVM, _) {
          final getDetails = consumerVM.getConsumerDetails?.data;
          final getLedger = consumerVM.getReports?.data?.ledger;
          final getRecentInvoice = invoiceVM.getRecentInvoice?.data ?? [];

          final pendingInvoices = getRecentInvoice.where((item) {
            final status = item.status?.toLowerCase().trim();
            return status == "partial" || status == "overdue";
          }).toList();

          final double totalOutstanding = pendingInvoices.fold(
            0.0,
            (sum, item) => sum + (item.outstanding ?? 0).toDouble(),
          );
          return Column(
            children: [
              CustomAppBar(title: getDetails?.name ?? ""),
              SizedBox(height: 10.h),
              Expanded(
                child: SingleChildScrollView(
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
                        CustomText(
                          text:
                              "${getDetails?.gstin ?? ""} · ${getDetails?.state ?? ""} · Credit ${getDetails?.creditPeriod ?? ""}",
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          maxLines: 2,
                          color: isDark
                              ? AppColors.darkMutedForeground
                              : AppColors.mutedForeground,
                        ),
                        SizedBox(height: 20.w),
                        Row(
                          children: [
                            Expanded(
                              child: CustomCard(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 6.h,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 38.h,
                                      width: 38.w,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary.withOpacity(
                                          0.12,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          11.r,
                                        ),
                                      ),
                                      child: Icon(
                                        Iconsax.message,
                                        size: 19.sp,
                                        color: AppColors.primaryLight,
                                      ),
                                    ),

                                    SizedBox(width: 9.w),

                                    Expanded(
                                      child: CustomText(
                                        text: "WhatsApp",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: isDark
                                            ? AppColors.darkMutedForeground
                                            : AppColors.mutedForeground,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(width: 10.w),

                            Expanded(
                              child: CustomCard(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 6.h,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 38.h,
                                      width: 38.w,
                                      decoration: BoxDecoration(
                                        color: AppColors.info.withOpacity(0.12),
                                        borderRadius: BorderRadius.circular(
                                          11.r,
                                        ),
                                      ),
                                      child: Icon(
                                        Iconsax.document_copy,
                                        size: 19.sp,
                                        color: AppColors.infoLight,
                                      ),
                                    ),

                                    SizedBox(width: 9.w),

                                    Expanded(
                                      child: CustomText(
                                        text: "Share Ledger",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: isDark
                                            ? AppColors.darkMutedForeground
                                            : AppColors.mutedForeground,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.w),
                        CustomCard(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 6.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                height: 38.h,
                                width: 38.w,
                                decoration: BoxDecoration(
                                  color: AppColors.info.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(11.r),
                                ),
                                child: Icon(
                                  Iconsax.document_copy,
                                  size: 19.sp,
                                  color: AppColors.infoLight,
                                ),
                              ),

                              SizedBox(width: 9.w),

                              CustomText(
                                text: "Email Reminder",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.w),

                        CustomCard(
                          child: Column(
                            children: [
                              CustomCard(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: 'OPENING BALANCE',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: isDark
                                          ? AppColors.darkMutedForeground
                                          : AppColors.mutedForeground,
                                    ),
                                    SizedBox(height: 5.h),
                                    CustomText(
                                      text:
                                          '₹${(getDetails?.openingBalance ?? 0).toStringAsFixed(2)}',
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                      color: isDark
                                          ? AppColors.darkForeground
                                          : AppColors.foreground,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomCard(
                                      child: Column(
                                        children: [
                                          CustomText(
                                            text: "CLOSING BALANCE",
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            maxLines: 2,
                                            color: isDark
                                                ? AppColors.darkMutedForeground
                                                : AppColors.mutedForeground,
                                          ),
                                          CustomText(
                                            text:
                                                "₹${getLedger?.closingBalance ?? ""}",
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w600,
                                            maxLines: 2,
                                            color: isDark
                                                ? AppColors.darkMutedForeground
                                                : AppColors.grey,
                                          ),

                                          CustomText(
                                            text: "Nil balance",
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w600,
                                            maxLines: 2,
                                            color: isDark
                                                ? AppColors.darkMutedForeground
                                                : AppColors.grey,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: CustomCard(
                                      child: Column(
                                        children: [
                                          CustomText(
                                            text: "OUTSTANDING",
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            maxLines: 2,
                                            color: isDark
                                                ? AppColors.darkMutedForeground
                                                : AppColors.mutedForeground,
                                          ),

                                          CustomText(
                                            text:
                                                "₹${totalOutstanding.toStringAsFixed(2)}",
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w600,
                                            maxLines: 2,
                                            color: isDark
                                                ? AppColors.darkMutedForeground
                                                : AppColors.grey,
                                          ),

                                          CustomText(
                                            text:
                                                "${pendingInvoices.length} pending invoice(s)",
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w600,
                                            maxLines: 2,
                                            color: isDark
                                                ? AppColors.darkMutedForeground
                                                : AppColors.grey,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.w),
                              CustomCard(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          height: 38.h,
                                          width: 38.w,
                                          decoration: BoxDecoration(
                                            color: AppColors.primary
                                                .withOpacity(0.12),
                                            borderRadius: BorderRadius.circular(
                                              11.r,
                                            ),
                                          ),
                                          child: Icon(
                                            Iconsax.sms,
                                            size: 19.sp,
                                            color: AppColors.primaryLight,
                                          ),
                                        ),
                                        SizedBox(width: 9.w),
                                        CustomText(
                                          text: getDetails?.email ?? "",
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          maxLines: 2,
                                          color: isDark
                                              ? AppColors.darkMutedForeground
                                              : AppColors.mutedForeground,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.w),
                                    Row(
                                      children: [
                                        Container(
                                          height: 38.h,
                                          width: 38.w,
                                          decoration: BoxDecoration(
                                            color: AppColors.primary
                                                .withOpacity(0.12),
                                            borderRadius: BorderRadius.circular(
                                              11.r,
                                            ),
                                          ),
                                          child: Icon(
                                            Iconsax.mobile,
                                            size: 19.sp,
                                            color: AppColors.primaryLight,
                                          ),
                                        ),
                                        SizedBox(width: 9.w),
                                        CustomText(
                                          text: getDetails?.contact ?? "",
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          maxLines: 2,
                                          color: isDark
                                              ? AppColors.darkMutedForeground
                                              : AppColors.mutedForeground,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.w),
                                    CustomText(
                                      text:
                                          "Contact:${getDetails?.mobile ?? ""}",
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      maxLines: 2,
                                      color: isDark
                                          ? AppColors.darkMutedForeground
                                          : AppColors.mutedForeground,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.w),
                        CustomCard(
                          padding: EdgeInsets.all(14.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 36.h,
                                    width: 36.w,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(
                                        0.10,
                                      ),
                                      borderRadius: BorderRadius.circular(11.r),
                                    ),
                                    child: Icon(
                                      Iconsax.receipt_2,
                                      size: 19.sp,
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
                                          text: "Pending Bills",
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: isDark
                                              ? AppColors.darkForeground
                                              : AppColors.foreground,
                                        ),

                                        SizedBox(height: 2.h),

                                        CustomText(
                                          text: "Your pending invoice summary",
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                          color: isDark
                                              ? AppColors.darkMutedForeground
                                              : AppColors.mutedForeground,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.w),
                              ListView.builder(
                                itemCount: getRecentInvoice.where((item) {
                                  final status = item.status
                                      ?.toLowerCase()
                                      .trim();
                                  return status == "partial" ||
                                      status == "overdue";
                                }).length,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  final pendingInvoices = getRecentInvoice
                                      .where((item) {
                                        final status = item.status
                                            ?.toLowerCase()
                                            .trim();

                                        return status == "partial" ||
                                            status == "overdue";
                                      })
                                      .toList();

                                  final item = pendingInvoices[index];

                                  final String invoiceNo = item.number ?? "-";
                                  final String invoiceDate = item.date ?? "-";
                                  final String dueDate = item.dueDate ?? "-";
                                  final String status = item.status ?? "-";

                                  final double total = (item.total ?? 0) .toDouble();
                                  final double outstanding = (item.outstanding ?? 0).toDouble();

                                  final bool isOverdue =  status.toLowerCase().trim() == "overdue";

                                  final bool isPartial = status.toLowerCase().trim() == "partial";

                                  final Color statusColor = isOverdue
                                      ? AppColors.errorLight
                                      : isPartial
                                      ? AppColors.infoLight
                                      : AppColors.primaryLight;

                                  final Color statusBackground = isOverdue
                                      ? AppColors.error.withOpacity(0.10)
                                      : isPartial
                                      ? AppColors.info.withOpacity(0.10)
                                      : AppColors.primary.withOpacity(0.10);

                                  String formatDate(String? date) {
                                    if (date == null || date.isEmpty) {
                                      return "-";
                                    }

                                    try {
                                      final parsedDate = DateTime.parse(date);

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

                                      return "${parsedDate.day.toString().padLeft(2, '0')} "
                                          "${months[parsedDate.month - 1]} "
                                          "${parsedDate.year}";
                                    } catch (e) {
                                      return date;
                                    }
                                  }

                                  String formatAmount(double amount) {
                                    return "₹${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match.group(1)},')}";
                                  }

                                  return Container(
                                    margin: EdgeInsets.only(bottom: 10.h),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? AppColors.darkSecondary.withOpacity(
                                              0.28,
                                            )
                                          : AppColors.card,
                                      borderRadius: BorderRadius.circular(14.r),
                                      border: Border.all(
                                        color: isDark
                                            ? AppColors.primaryLight
                                                  .withOpacity(0.08)
                                            : AppColors.border,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 8,
                                          spreadRadius: 0,
                                          offset: const Offset(0, 2),
                                          color: Colors.black.withOpacity(0.03),
                                        ),
                                      ],
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.w),
                                      child: Column(
                                        children: [
                                          // =========================
                                          // TOP ROW
                                          // =========================
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                height: 40.h,
                                                width: 40.w,
                                                decoration: BoxDecoration(
                                                  color: AppColors.primary
                                                      .withOpacity(0.10),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        11.r,
                                                      ),
                                                ),
                                                child: Icon(
                                                  Iconsax.receipt_item,
                                                  size: 19.sp,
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
                                                      text: invoiceNo,
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: isDark
                                                          ? AppColors
                                                                .darkForeground
                                                          : AppColors
                                                                .foreground,
                                                    ),

                                                    SizedBox(height: 3.h),

                                                    CustomText(
                                                      text: "Invoice",
                                                      fontSize: 10.5,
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

                                              // STATUS
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 10.w,
                                                  vertical: 6.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: statusBackground,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        20.r,
                                                      ),
                                                  border: Border.all(
                                                    color: statusColor
                                                        .withOpacity(0.25),
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      height: 6.h,
                                                      width: 6.w,
                                                      decoration: BoxDecoration(
                                                        color: statusColor,
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),

                                                    SizedBox(width: 5.w),

                                                    CustomText(
                                                      text: status
                                                          .toUpperCase(),
                                                      fontSize: 9.5,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: statusColor,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 14.h),

                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 10.w,
                                                    vertical: 9.h,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors
                                                              .darkBackground
                                                              .withOpacity(0.30)
                                                        : AppColors.muted
                                                              .withOpacity(
                                                                0.35,
                                                              ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Iconsax.calendar_1,
                                                        size: 15.sp,
                                                        color:
                                                            AppColors.infoLight,
                                                      ),

                                                      SizedBox(width: 7.w),

                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            CustomText(
                                                              text:
                                                                  "Invoice Date",
                                                              fontSize: 9.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: isDark
                                                                  ? AppColors
                                                                        .darkMutedForeground
                                                                  : AppColors
                                                                        .mutedForeground,
                                                            ),

                                                            SizedBox(
                                                              height: 2.h,
                                                            ),

                                                            CustomText(
                                                              text: formatDate(
                                                                invoiceDate,
                                                              ),
                                                              fontSize: 11.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: isDark
                                                                  ? AppColors
                                                                        .darkForeground
                                                                  : AppColors
                                                                        .foreground,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              SizedBox(width: 8.w),

                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 10.w,
                                                    vertical: 9.h,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: isOverdue
                                                        ? AppColors.error
                                                              .withOpacity(0.06)
                                                        : isDark
                                                        ? AppColors
                                                              .darkBackground
                                                              .withOpacity(0.30)
                                                        : AppColors.muted
                                                              .withOpacity(
                                                                0.35,
                                                              ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Iconsax.timer_1,
                                                        size: 15.sp,
                                                        color: isOverdue
                                                            ? AppColors
                                                                  .errorLight
                                                            : AppColors
                                                                  .warningLight,
                                                      ),

                                                      SizedBox(width: 7.w),

                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            CustomText(
                                                              text: "Due Date",
                                                              fontSize: 9.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: isDark
                                                                  ? AppColors
                                                                        .darkMutedForeground
                                                                  : AppColors
                                                                        .mutedForeground,
                                                            ),

                                                            SizedBox(
                                                              height: 2.h,
                                                            ),

                                                            CustomText(
                                                              text: formatDate(
                                                                dueDate,
                                                              ),
                                                              fontSize: 11.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: isOverdue
                                                                  ? AppColors
                                                                        .errorLight
                                                                  : isDark
                                                                  ? AppColors
                                                                        .darkForeground
                                                                  : AppColors
                                                                        .foreground,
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

                                          SizedBox(height: 8.h),

                                         
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10.w,
                                              vertical: 10.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isDark
                                                  ? AppColors.darkBackground
                                                        .withOpacity(0.25)
                                                  : AppColors.muted.withOpacity(
                                                      0.25,
                                                    ),
                                              borderRadius:
                                                  BorderRadius.circular(11.r),
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      CustomText(
                                                        text: "Total Amount",
                                                        fontSize: 9.5,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),

                                                      SizedBox(height: 3.h),

                                                      CustomText(
                                                        text: formatAmount(
                                                          total,
                                                        ),
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkForeground
                                                            : AppColors
                                                                  .foreground,
                                                      ),
                                                    ],
                                                  ),
                                                ),

                                                Container(
                                                  height: 32.h,
                                                  width: 1,
                                                  color: isDark
                                                      ? AppColors.primaryLight
                                                            .withOpacity(0.10)
                                                      : AppColors.border,
                                                ),

                                                Expanded(
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 12.w,
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        CustomText(
                                                          text: "Outstanding",
                                                          fontSize: 9.5,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkMutedForeground
                                                              : AppColors
                                                                    .mutedForeground,
                                                        ),

                                                        SizedBox(height: 3.h),

                                                        CustomText(
                                                          text: formatAmount(
                                                            outstanding,
                                                          ),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                          color: isOverdue
                                                              ? AppColors
                                                                    .errorLight
                                                              : AppColors
                                                                    .warningLight,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),

                                    
                                                InkWell(
                                                  onTap:
                                                      _downloadingInvoiceId !=
                                                          null
                                                      ? null
                                                      : () => _openInvoicePdf(
                                                          item.id,
                                                        ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        9.r,
                                                      ),
                                                  child: Container(
                                                    height: 36.h,
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          horizontal: 11.w,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.primary
                                                          .withOpacity(0.10),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            9.r,
                                                          ),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .primaryLight
                                                            .withOpacity(0.20),
                                                      ),
                                                    ),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        if (_downloadingInvoiceId ==
                                                            item.id)
                                                          SizedBox(
                                                            width: 16.sp,
                                                            height: 16.sp,
                                                            child:
                                                                const CircularProgressIndicator(
                                                                  strokeWidth:
                                                                      2,
                                                                ),
                                                          )
                                                        else
                                                          Icon(
                                                            Iconsax
                                                                .document_download,
                                                            size: 16.sp,
                                                            color: AppColors
                                                                .primaryLight,
                                                          ),

                                                        SizedBox(width: 5.w),

                                                        CustomText(
                                                          text:
                                                              _downloadingInvoiceId ==
                                                                  item.id
                                                              ? "Opening..."
                                                              : "PDF",
                                                          fontSize: 10.5,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                          color: AppColors
                                                              .primaryLight,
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
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.w),
                        CustomCard(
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
                                child: CustomText(
                                  text: "Full ledger (running balance)",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? AppColors.darkForeground
                                      : AppColors.foreground,
                                ),
                              ),

                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: getLedger?.entries?.length ?? 0,
                                padding: EdgeInsets.only(bottom: 10.h),
                                itemBuilder: (context, index) {
                                  final item = getLedger?.entries?[index];

                                  final double debitAmount = item?.debit ?? 0.0;
                                  final double creditAmount =
                                      item?.credit ?? 0.0;

                                  final bool isDebit = debitAmount > 0;
                                  final bool isCredit = creditAmount > 0;

                                  return Padding(
                                    padding: EdgeInsets.fromLTRB(
                                      12.w,
                                      index == 0 ? 0 : 7.h,
                                      12.w,
                                      7.h,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.all(12.w),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.darkSecondary
                                                  .withOpacity(0.28)
                                            : AppColors.muted.withOpacity(0.55),
                                        borderRadius: BorderRadius.circular(
                                          14.r,
                                        ),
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
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                height: 34.h,
                                                width: 34.w,
                                                decoration: BoxDecoration(
                                                  color: isCredit
                                                      ? AppColors.success
                                                            .withOpacity(0.10)
                                                      : isDebit
                                                      ? AppColors.primary
                                                            .withOpacity(0.10)
                                                      : AppColors.muted
                                                            .withOpacity(0.10),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        10.r,
                                                      ),
                                                ),
                                                child: Icon(
                                                  isCredit
                                                      ? Iconsax.money_recive
                                                      : isDebit
                                                      ? Iconsax.receipt_2
                                                      : Iconsax.receipt_2,
                                                  size: 17.sp,
                                                  color: isCredit
                                                      ? AppColors.successLight
                                                      : isDebit
                                                      ? AppColors.primaryLight
                                                      : AppColors
                                                            .mutedForeground,
                                                ),
                                              ),

                                              SizedBox(width: 9.w),

                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text:
                                                          item?.particulars ??
                                                          "-",
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: isDark
                                                          ? AppColors
                                                                .darkForeground
                                                          : AppColors
                                                                .foreground,
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),

                                                    SizedBox(height: 3.h),

                                                    CustomText(
                                                      text: item?.date ?? "-",
                                                      fontSize: 11.5,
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
                                            ],
                                          ),

                                          SizedBox(height: 12.h),

                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10.w,
                                              vertical: 9.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isDark
                                                  ? AppColors.darkBackground
                                                        .withOpacity(0.25)
                                                  : AppColors.card,
                                              borderRadius:
                                                  BorderRadius.circular(11.r),
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child:
                                                      WidgetHelper.buildLedgerValue(
                                                        title: "Debit",
                                                        value: debitAmount
                                                            .toStringAsFixed(2),
                                                        isDark: isDark,
                                                      ),
                                                ),

                                                Container(
                                                  width: 1,
                                                  height: 30.h,
                                                  color: isDark
                                                      ? AppColors.primaryLight
                                                            .withOpacity(0.10)
                                                      : AppColors.border,
                                                ),

                                                Expanded(
                                                  child:
                                                      WidgetHelper.buildLedgerValue(
                                                        title: "Credit",
                                                        value: creditAmount
                                                            .toStringAsFixed(2),
                                                        isDark: isDark,
                                                        valueColor: isCredit
                                                            ? AppColors
                                                                  .successLight
                                                            : null,
                                                      ),
                                                ),

                                                Container(
                                                  width: 1,
                                                  height: 30.h,
                                                  color: isDark
                                                      ? AppColors.primaryLight
                                                            .withOpacity(0.10)
                                                      : AppColors.border,
                                                ),

                                                Expanded(
                                                  child:
                                                      WidgetHelper.buildLedgerValue(
                                                        title: "Balance",
                                                        value:
                                                            (item?.balance ??
                                                                    0.0)
                                                                .toStringAsFixed(
                                                                  2,
                                                                ),
                                                        isDark: isDark,
                                                        valueColor: AppColors
                                                            .primaryLight,
                                                        alignEnd: true,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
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
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
