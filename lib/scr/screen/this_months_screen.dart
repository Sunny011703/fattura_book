import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/helper/widget_helper.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/screen/report_export_service.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:open_filex/open_filex.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_recent_invoice_model.dart';

class ThisMonthsScreen extends StatefulWidget {
  const ThisMonthsScreen({super.key});

  @override
  State<ThisMonthsScreen> createState() => _ThisMonthsScreenState();
}

class _ThisMonthsScreenState extends State<ThisMonthsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeController>().getInvoicesAPi(context);
    });
  }
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,

      body: Column(
        children: [
          CustomAppBar(
            title: 'Monthly Reports',
            actionIcon: Iconsax.chart_2,
            onActionTap: () {
            },
          ),

          Consumer<HomeController>(
            builder: (context, reportVm, _) {
              final invoices = reportVm.getRecentInvoice?.data ?? [];

              // ============================================================
              // API DATA SE REPORT COUNTS
              // ============================================================

              final salesInvoices = invoices.where((invoice) {
                return invoice.type?.toLowerCase() == 'sales';
              }).toList();

              final purchaseInvoices = invoices.where((invoice) {
                return invoice.type?.toLowerCase() == 'purchase';
              }).toList();

              final outstandingInvoices = invoices.where((invoice) {
                return (invoice.outstanding ?? 0) > 0;
              }).toList();

              final customerOutstanding = invoices.where((invoice) {
                return invoice.partyKind?.toLowerCase() == 'customer' &&
                    (invoice.outstanding ?? 0) > 0;
              }).toList();

              final vendorOutstanding = invoices.where((invoice) {
                return invoice.partyKind?.toLowerCase() == 'vendor' &&
                    (invoice.outstanding ?? 0) > 0;
              }).toList();

              final ageingInvoices = invoices.where((invoice) {
                return invoice.status?.toLowerCase() == 'overdue';
              }).toList();

              final paymentHistory = invoices.where((invoice) {
                return (invoice.paid ?? 0) > 0;
              }).toList();

              final monthlySummary = invoices;
              final reports = [
                {
                  'title': 'Sales Register',
                  'rows': '${salesInvoices.length} rows',
                  'data': salesInvoices,
                },
                {
                  'title': 'Purchase Register',
                  'rows': '${purchaseInvoices.length} rows',
                  'data': purchaseInvoices,
                },
                {
                  'title': 'Outstanding Report',
                  'rows': '${outstandingInvoices.length} rows',
                  'data': outstandingInvoices,
                },
                {
                  'title': 'Customer Outstanding',
                  'rows': '${customerOutstanding.length} rows',
                  'data': customerOutstanding,
                },
                {
                  'title': 'Vendor Outstanding',
                  'rows': '${vendorOutstanding.length} rows',
                  'data': vendorOutstanding,
                },
                {
                  'title': 'Ageing Report',
                  'rows': '${ageingInvoices.length} rows',
                  'data': ageingInvoices,
                },
                {
                  'title': 'Payment History',
                  'rows': '${paymentHistory.length} rows',
                  'data': paymentHistory,
                },
                {
                  'title': 'Monthly Summary',
                  'rows': '${monthlySummary.length} rows',
                  'data': monthlySummary,
                },
              ];

              return Expanded(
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
                          "One-click Excel and PDF exports across sales, purchase, outstanding and payments.",
                          color: isDark
                              ? AppColors.darkMutedForeground
                              : AppColors.grey,
                          fontWeight: FontWeight.w500,
                        ),

                        SizedBox(height: 15.h),

                        Row(
                          children: [
                            Expanded(
                              child: WidgetHelper.buildSummaryCard(
                                height: 100.h,
                                context: context,
                                cardColor: isDark
                                    ? AppColors.darkCard
                                    : AppColors.card,
                                title: 'TOTAL RECEIVABLE',
                                amount: '₹0',
                                icon: Iconsax.trend_up,
                                iconColor: AppColors.primaryLight,
                                iconBackgroundColor:
                                AppColors.primary.withOpacity(0.18),
                              ),
                            ),

                            SizedBox(width: 14.w),

                            Expanded(
                              child: WidgetHelper.buildSummaryCard(
                                height: 100.h,
                                context: context,
                                cardColor: isDark
                                    ? AppColors.darkCard
                                    : AppColors.card,
                                title: 'TOTAL PAYABLE',
                                amount: '₹19',
                                icon: Iconsax.trend_down,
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
                          title: 'OVERDUE',
                          amount: '₹19',
                          icon: Iconsax.trend_down,
                          iconColor: AppColors.infoLight,
                          iconBackgroundColor:
                          AppColors.info.withOpacity(0.16),
                        ),

                        SizedBox(height: 15.h),

                        CustomText(
                          text: "All reports",
                          color: isDark
                              ? AppColors.darkMutedForeground
                              : AppColors.grey,
                          fontWeight: FontWeight.w500,
                          fontSize: 17.sp,
                        ),

                        CustomText(
                          text: "Click Excel or PDF to download.",
                          fontSize: 12.sp,
                          color: isDark
                              ? AppColors.darkMutedForeground
                              : AppColors.grey,
                        ),

                        SizedBox(height: 10.h),

                        CustomCard(
                          padding: EdgeInsets.only(bottom: 100),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics:
                            const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,

                            // API ke according
                            itemCount: reports.length,

                            itemBuilder: (context, index) {
                              final report = reports[index];

                              final Color titleColor = isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground;

                              final Color subtitleColor = isDark
                                  ? AppColors.darkMutedForeground
                                  : AppColors.mutedForeground;

                              final Color dividerColor = isDark
                                  ? AppColors.primaryLight
                                  .withOpacity(0.10)
                                  : AppColors.border;

                              return Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 16.h,
                                ),
                                decoration: BoxDecoration(
                                  border: index == reports.length - 1
                                      ? null
                                      : Border(
                                    bottom: BorderSide(
                                      color: dividerColor,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    // ==================================================
                                    // REPORT NAME + ROW COUNT
                                    // ==================================================

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          CustomText(
                                            text:
                                            report['title'] as String,
                                            fontSize: 15,
                                            fontWeight:
                                            FontWeight.w700,
                                            color: titleColor,
                                            maxLines: 1,
                                            overflow:
                                            TextOverflow.ellipsis,
                                          ),

                                          SizedBox(height: 4.h),

                                          CustomText(
                                            text:
                                            report['rows'] as String,
                                            fontSize: 12,
                                            fontWeight:
                                            FontWeight.w500,
                                            color: subtitleColor,
                                          ),
                                        ],
                                      ),
                                    ),

                                    InkWell(
                                      onTap: () async {
                                        try {
                                          final reportTitle =
                                          report['title'] as String;

                                          final reportData =
                                          List<Data>.from(
                                            report['data'] as List,
                                          );

                                          if (reportData.isEmpty) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  'Is report mein data nahi hai',
                                                ),
                                              ),
                                            );
                                            return;
                                          }

                                          showDialog(
                                            context: context,
                                            barrierDismissible: false,
                                            builder: (_) {
                                              return const Center(
                                                child: CircularProgressIndicator(),
                                              );
                                            },
                                          );

                                          final file =
                                          await ReportExportService.generateExcel(
                                            reportTitle: reportTitle,
                                            invoices: reportData,
                                          );

                                          if (!context.mounted) return;

                                          Navigator.pop(context);

                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Excel saved: ${file.path}',
                                              ),
                                            ),
                                          );

                                          // Excel ko bhi open karna hai
                                          await OpenFilex.open(file.path);
                                        } catch (e) {
                                          if (context.mounted) {
                                            Navigator.of(context).pop();

                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Excel error: $e',
                                                ),
                                              ),
                                            );
                                          }
                                        }
                                      },
                                      borderRadius: BorderRadius.circular(10.r),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 8.h,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Iconsax.document_download,
                                              size: 19.sp,
                                              color: titleColor,
                                            ),
                                            SizedBox(width: 6.w),
                                            CustomText(
                                              text: 'Excel',
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: titleColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    SizedBox(width: 12.w),

                                    InkWell(
                                      onTap: () async {
                                        try {
                                          final reportTitle =
                                          report['title'] as String;

                                          final reportData =
                                          List<Data>.from(
                                            report['data'] as List,
                                          );

                                          if (reportData.isEmpty) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  'Is report mein data nahi hai',
                                                ),
                                              ),
                                            );
                                            return;
                                          }

                                          // ========================================================
                                          // LOADING
                                          // ========================================================

                                          showDialog(
                                            context: context,
                                            barrierDismissible: false,
                                            builder: (_) {
                                              return const Center(
                                                child: CircularProgressIndicator(),
                                              );
                                            },
                                          );

                                          // ========================================================
                                          // GENERATE PDF
                                          // ========================================================

                                          final file =
                                          await ReportExportService.generatePdf(
                                            reportTitle: reportTitle,
                                            invoices: reportData,
                                          );

                                          if (!context.mounted) return;

                                          // Close loading
                                          Navigator.pop(context);

                                          // ========================================================
                                          // OPEN PDF
                                          // ========================================================

                                          final result =
                                          await OpenFilex.open(file.path);

                                          debugPrint(
                                            'PDF OPEN RESULT => ${result.type}',
                                          );

                                          if (!context.mounted) return;

                                          if (result.type != ResultType.done) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'PDF saved: ${file.path}',
                                                ),
                                              ),
                                            );
                                          }
                                        } catch (e) {
                                          debugPrint(
                                            'PDF ERROR => $e',
                                          );

                                          if (!context.mounted) return;

                                          Navigator.pop(context);

                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'PDF error: $e',
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      borderRadius: BorderRadius.circular(10.r),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 8.h,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Iconsax.document,
                                              size: 19.sp,
                                              color: titleColor,
                                            ),
                                            SizedBox(width: 6.w),
                                            CustomText(
                                              text: 'PDF',
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: titleColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 50.w),
                                  ],
                                ),
                              );
                            },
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
    );
  }
}