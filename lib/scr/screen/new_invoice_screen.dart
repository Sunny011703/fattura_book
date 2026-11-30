import 'dart:convert';
import 'dart:io';

import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/helper/widget_helper.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/invoice_controller.dart';
import 'package:fattura_book_new_15_aug/scr/screen/create_gst_compliant_Invoice_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/new_purchase_invoice_screen.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:fattura_book_new_15_aug/scr/widget/dashed_border_painter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class NewInvoiceScreen extends StatefulWidget {
  final bool isBack;
  const NewInvoiceScreen({super.key, this.isBack = true});

  @override
  State<NewInvoiceScreen> createState() => _NewInvoiceScreenState();
}

class _NewInvoiceScreenState extends State<NewInvoiceScreen> {
  int selectedIndex = 0;
  String? downloadingInvoiceId;
  int selectedInvoiceType = 0;

  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  final ScrollController invoiceScrollController = ScrollController();

  bool isSearchActive = false;

  @override
  void initState() {
    super.initState();

    searchFocusNode.addListener(() {
      if (!mounted) return;

      if (searchFocusNode.hasFocus) {
        setState(() {
          isSearchActive = true;
        });
      }
    });

    invoiceScrollController.addListener(() {
      if (!mounted) return;

      if (invoiceScrollController.position.pixels > 40 && isSearchActive) {
        setState(() {
          isSearchActive = false;
        });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeController>().getInvoicesAPi(context);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    invoiceScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        children: [
          CustomAppBar(title: 'New Invoice', showBackButton: widget.isBack),
          Consumer<HomeController>(
            builder: (context, invoiceVM, _) {
              final getRecentInvoice = invoiceVM.getRecentInvoice?.data ?? [];
              final List<dynamic> filteredInvoices = selectedInvoiceType == 0
                  ? getRecentInvoice
                  : getRecentInvoice.where((invoice) {
                      final String type = (invoice.type ?? '')
                          .toString()
                          .toLowerCase()
                          .trim()
                          .replaceAll('_', ' ')
                          .replaceAll('-', ' ');

                      switch (selectedInvoiceType) {
                        case 1:
                          return type == 'sale' || type == 'sales';
                        case 2:
                          return type == 'purchase' || type == 'purchases';
                        case 3:
                          return type == 'credit' ||
                              type == 'credit note' ||
                              type == 'credit notes';
                        case 4:
                          return type == 'debit' ||
                              type == 'debit note' ||
                              type == 'debit notes';
                        default:
                          return true;
                      }
                    }).toList();

              final String searchText = searchController.text
                  .toLowerCase()
                  .trim();
              final List<dynamic> searchedInvoices = searchText.isEmpty
                  ? filteredInvoices
                  : filteredInvoices.where((invoice) {
                      final String number = (invoice.number ?? '')
                          .toString()
                          .toLowerCase();
                      final String party = (invoice.partyNameSnapshot ?? '')
                          .toString()
                          .toLowerCase();
                      final String amount = (invoice.total ?? '')
                          .toString()
                          .toLowerCase();
                      final String type = (invoice.type ?? '')
                          .toString()
                          .toLowerCase();
                      return number.contains(searchText) ||
                          party.contains(searchText) ||
                          amount.contains(searchText) ||
                          type.contains(searchText);
                    }).toList();

              return Expanded(
                child: SingleChildScrollView(
                  controller: invoiceScrollController,
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 10.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Visibility(
                        visible: !isSearchActive,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: CustomText(
                                    text:
                                        'Upload invoices — AI extracts party, amounts and due dates automatically.',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    maxLines: 2,
                                    color: isDark
                                        ? AppColors.darkMutedForeground
                                        : AppColors.mutedForeground,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 20.h),
                            CustomPaint(
                              painter: DashedBorderPainter(
                                color: isDark
                                    ? AppColors.primaryLight.withOpacity(0.18)
                                    : AppColors.primary.withOpacity(0.20),
                                radius: 22.r,
                                dashWidth: 8,
                                dashSpace: 7,
                                strokeWidth: 1.5,
                              ),
                              child: Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 18.w,
                                  vertical: 0.h,
                                ),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.darkCard.withOpacity(0.45)
                                      : AppColors.card.withOpacity(0.45),
                                  borderRadius: BorderRadius.circular(22.r),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 18.h),
                                    CustomText(
                                      text:
                                          'Choose invoice type, then drop or browse the file',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? AppColors.darkForeground
                                          : AppColors.foreground,
                                      textAlign: TextAlign.center,
                                    ),

                                    SizedBox(height: 6.h),

                                    CustomText(
                                      text:
                                          'PDF · JPG · PNG · up to 20 MB — we fill in what we can read and you check it before saving',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                      color: isDark
                                          ? AppColors.darkMutedForeground
                                          : AppColors.mutedForeground,
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    SizedBox(height: 8.h),
                                    CustomText(
                                      text: "Sales",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),

                                    SizedBox(width: 12.w),

                                    Row(
                                      children: [
                                        Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      CreateGstCompliantInvoiceScreen(),
                                                ),
                                              );
                                            },
                                            borderRadius: BorderRadius.circular(
                                              18.r,
                                            ),
                                            child: Container(
                                              height: 40.h,
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 10.w,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.primaryLight,
                                                borderRadius:
                                                    BorderRadius.circular(12.r),
                                                border: Border.all(
                                                  color: AppColors.primaryLight,
                                                  width: 1,
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: AppColors.primary
                                                        .withOpacity(0.18),
                                                    blurRadius: 10,
                                                    offset: const Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    Iconsax.magicpen,
                                                    size: 21.sp,
                                                    color: AppColors
                                                        .darkBackground,
                                                  ),

                                                  SizedBox(width: 8.w),
                                                  CustomText(
                                                    text: 'New Sales Invoice',
                                                    fontSize: 14.5,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors
                                                        .darkBackground,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        WidgetHelper.buildUploadButton(
                                          label: 'Upload Sales Invoice',
                                          icon: Iconsax.document_upload,
                                          backgroundColor: Colors.transparent,
                                          textColor: AppColors.darkBackground,
                                          borderColor: AppColors.primaryLight,
                                          onTap: () async {
                                            try {
                                              final List<PlatformFile> result =
                                                  await FilePicker.pickFiles(
                                                    type: FileType.custom,
                                                    allowedExtensions: ['pdf'],
                                                  );

                                              if (result.isEmpty) {
                                                return;
                                              }

                                              final PlatformFile file =
                                                  result.first;

                                              debugPrint(
                                                'PDF Name: ${file.name}',
                                              );
                                              debugPrint(
                                                'PDF Path: ${file.path}',
                                              );

                                              if (file.path == null ||
                                                  file.path!.isEmpty) {
                                                debugPrint(
                                                  'PDF path not available',
                                                );
                                                return;
                                              }

                                              // Read PDF
                                              final File pdfFile = File(
                                                file.path!,
                                              );
                                              final List<int> pdfBytes =
                                                  await pdfFile.readAsBytes();

                                              // PDF -> Base64
                                              final String dataBase64 =
                                                  base64Encode(pdfBytes);

                                              if (!context.mounted) return;

                                              final invoiceVM = context
                                                  .read<InvoiceController>();

                                              // Extract API
                                              final extractedData =
                                                  await invoiceVM.extractApi(
                                                    context: context,
                                                    filename: file.name,
                                                    mimeType: 'application/pdf',
                                                    dataBase64: dataBase64,
                                                    hintType: 'sales',
                                                  );

                                              if (!context.mounted ||
                                                  extractedData == null) {
                                                return;
                                              }

                                              // Open bottom sheet
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.vertical(
                                                        top: Radius.circular(
                                                          24.r,
                                                        ),
                                                      ),
                                                ),
                                                builder: (context) {
                                                  return FractionallySizedBox(
                                                    heightFactor: 0.85,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.vertical(
                                                            top:
                                                                Radius.circular(
                                                                  24.r,
                                                                ),
                                                          ),
                                                      child:
                                                          NewPurchaseInvoiceScreen(
                                                            invoiceType:
                                                                'sales',
                                                            extractedData:
                                                                extractedData,
                                                          ),
                                                    ),
                                                  );
                                                },
                                              );
                                            } catch (e, stackTrace) {
                                              debugPrint('Sales PDF error: $e');
                                              debugPrintStack(
                                                stackTrace: stackTrace,
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8.h),
                                    CustomText(
                                      text: "Purchase",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),

                                    SizedBox(width: 12.w),
                                    Wrap(
                                      alignment: WrapAlignment.center,
                                      spacing: 8.w,
                                      runSpacing: 8.h,
                                      children: [
                                        WidgetHelper.buildUploadButton(
                                          label: 'New Purchase Invoice',
                                          icon: Iconsax.magicpen,
                                          backgroundColor:
                                              AppColors.primaryLight,
                                          textColor: isDark
                                              ? AppColors.darkForeground
                                              : AppColors.foreground,
                                          borderColor: isDark
                                              ? AppColors.primaryLight
                                                    .withOpacity(0.22)
                                              : AppColors.border,
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const NewPurchaseInvoiceScreen(
                                                      invoiceType: 'purchase',
                                                    ),
                                              ),
                                            );
                                          },
                                        ),
                                        WidgetHelper.buildUploadButton(
                                          label: 'Upload Purchase Invoice',
                                          icon: Iconsax.document_upload,
                                          backgroundColor: isDark
                                              ? AppColors.primary.withOpacity(
                                                  0.22,
                                                )
                                              : AppColors.secondary,
                                          textColor: isDark
                                              ? AppColors.darkForeground
                                              : AppColors.primaryDark,
                                          borderColor: AppColors.primaryLight
                                              .withOpacity(0.18),
                                          onTap: () async {
                                            try {
                                              final List<PlatformFile> result =
                                                  await FilePicker.pickFiles(
                                                    type: FileType.custom,
                                                    allowedExtensions: ['pdf'],
                                                  );

                                              if (result.isEmpty) {
                                                return;
                                              }

                                              final PlatformFile file =
                                                  result.first;

                                              debugPrint(
                                                'PDF Name: ${file.name}',
                                              );
                                              debugPrint(
                                                'PDF Path: ${file.path}',
                                              );

                                              if (file.path == null ||
                                                  file.path!.isEmpty) {
                                                debugPrint(
                                                  'PDF path not available',
                                                );
                                                return;
                                              }

                                              // Read PDF
                                              final File pdfFile = File(
                                                file.path!,
                                              );
                                              final List<int> pdfBytes =
                                                  await pdfFile.readAsBytes();

                                              // PDF -> Base64
                                              final String dataBase64 =
                                                  base64Encode(pdfBytes);

                                              if (!context.mounted) return;

                                              final invoiceVM = context
                                                  .read<InvoiceController>();

                                              // Extract API
                                              final extractedData =
                                                  await invoiceVM.extractApi(
                                                    context: context,
                                                    filename: file.name,
                                                    mimeType: 'application/pdf',
                                                    dataBase64: dataBase64,
                                                    hintType: 'purchase',
                                                  );

                                              if (!context.mounted ||
                                                  extractedData == null) {
                                                return;
                                              }

                                              // Open bottom sheet
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.vertical(
                                                        top: Radius.circular(
                                                          24.r,
                                                        ),
                                                      ),
                                                ),
                                                builder: (context) {
                                                  return FractionallySizedBox(
                                                    heightFactor: 0.85,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.vertical(
                                                            top:
                                                                Radius.circular(
                                                                  24.r,
                                                                ),
                                                          ),
                                                      child:
                                                          NewPurchaseInvoiceScreen(
                                                            invoiceType:
                                                                'purchase',
                                                            extractedData:
                                                                extractedData,
                                                          ),
                                                    ),
                                                  );
                                                },
                                              );
                                            } catch (e, stackTrace) {
                                              debugPrint(
                                                'Purchase PDF error: $e',
                                              );
                                              debugPrintStack(
                                                stackTrace: stackTrace,
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 16.h),

                                    CustomText(
                                      text:
                                          'Sales invoices link to customers • Purchase invoices link to vendors',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                      color: isDark
                                          ? AppColors.darkMutedForeground
                                          : AppColors.mutedForeground,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 20.h),
                            Container(
                              height: 58.h,
                              padding: EdgeInsets.all(7.w),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.10),
                                borderRadius: BorderRadius.circular(30.r),
                                border: Border.all(
                                  color: AppColors.primaryLight.withOpacity(
                                    0.10,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  _buildInvoiceTypeTab(title: 'All', index: 0),
                                  _buildInvoiceTypeTab(
                                    title: 'Sales',
                                    index: 1,
                                  ),
                                  _buildInvoiceTypeTab(
                                    title: 'Purchase',
                                    index: 2,
                                  ),
                                  _buildInvoiceTypeTab(
                                    title: 'Credit',
                                    index: 3,
                                  ),
                                  _buildInvoiceTypeTab(
                                    title: 'Debit',
                                    index: 4,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 15.h),
                      CustomTextField(
                        controller: searchController,
                        focusNode: searchFocusNode,
                        hint: 'Search invoice, party, amount...',
                        prefixIcon: Iconsax.search_normal_1,
                        keyboardType: TextInputType.text,
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                      SizedBox(height: 15.h),
                      CustomCard(
                        padding: EdgeInsets.all(12.w),
                        child: searchedInvoices.isEmpty
                            ? Padding(
                                padding: EdgeInsets.symmetric(vertical: 35.h),
                                child: Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Iconsax.document_text_1,
                                        size: 42.sp,
                                        color: isDark
                                            ? AppColors.darkMutedForeground
                                            : AppColors.mutedForeground,
                                      ),

                                      SizedBox(height: 12.h),

                                      CustomText(
                                        text: 'No invoices found',
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: isDark
                                            ? AppColors.darkForeground
                                            : AppColors.foreground,
                                        textAlign: TextAlign.center,
                                      ),

                                      SizedBox(height: 5.h),

                                      CustomText(
                                        text:
                                            searchController.text
                                                .trim()
                                                .isNotEmpty
                                            ? 'No invoice matches your search.'
                                            : 'No invoices available.',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: isDark
                                            ? AppColors.darkMutedForeground
                                            : AppColors.mutedForeground,
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: searchedInvoices.length,
                                itemBuilder: (context, index) {
                                  final invoice = searchedInvoices[index];
                                  final bool isPaid =
                                      invoice.status?.toLowerCase() == "paid";

                                  return Padding(
                                    padding: EdgeInsets.only(
                                      bottom:
                                          index == searchedInvoices.length - 1
                                          ? 0
                                          : 12.h,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.all(14.w),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.darkSecondary
                                                  .withOpacity(0.45)
                                            : AppColors.card,
                                        borderRadius: BorderRadius.circular(
                                          18.r,
                                        ),
                                        border: Border.all(
                                          color: isDark
                                              ? AppColors.primaryLight
                                                    .withOpacity(0.10)
                                              : AppColors.border,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: isDark
                                                ? Colors.black.withOpacity(0.08)
                                                : AppColors.primary.withOpacity(
                                                    0.04,
                                                  ),
                                            blurRadius: 14,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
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
                                                height: 42.h,
                                                width: 42.w,
                                                decoration: BoxDecoration(
                                                  color: AppColors.primaryLight
                                                      .withOpacity(0.12),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        13.r,
                                                      ),
                                                ),
                                                child: Icon(
                                                  Iconsax.document_text,
                                                  size: 20.sp,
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
                                                      text:
                                                          invoice.number ?? "",
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: isDark
                                                          ? AppColors
                                                                .darkForeground
                                                          : AppColors
                                                                .foreground,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),

                                                    SizedBox(height: 4.h),

                                                    Row(
                                                      children: [
                                                        Icon(
                                                          Iconsax.profile_2user,
                                                          size: 13.sp,
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkMutedForeground
                                                              : AppColors
                                                                    .mutedForeground,
                                                        ),

                                                        SizedBox(width: 5.w),

                                                        Expanded(
                                                          child: CustomText(
                                                            text:
                                                                invoice
                                                                    .partyNameSnapshot ??
                                                                "",
                                                            fontSize: 11.5,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color: isDark
                                                                ? AppColors
                                                                      .darkMutedForeground
                                                                : AppColors
                                                                      .mutedForeground,
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              SizedBox(width: 8.w),

                                              WidgetHelper.buildTypeBadge(
                                                text: invoice.type ?? "",
                                                isDark: isDark,
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 14.h),

                                          Container(
                                            width: double.infinity,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 13.w,
                                              vertical: 11.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isDark
                                                  ? AppColors.darkBackground
                                                  : AppColors.muted.withOpacity(
                                                      0.45,
                                                    ),
                                              borderRadius:
                                                  BorderRadius.circular(13.r),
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
                                                        text: 'Invoice Total',
                                                        fontSize: 10.5,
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
                                                        text:
                                                            '₹${invoice.total ?? 0}',
                                                        fontSize: 19,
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
                                                  height: 34.h,
                                                  width: 1.w,
                                                  color: isDark
                                                      ? AppColors
                                                            .darkMutedForeground
                                                            .withOpacity(0.15)
                                                      : AppColors.border,
                                                ),

                                                SizedBox(width: 13.w),

                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    CustomText(
                                                      text: 'GST',
                                                      fontSize: 10.5,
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
                                                      text:
                                                          '₹${invoice.igst ?? 0}',
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: AppColors
                                                          .primaryLight,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),

                                          SizedBox(height: 13.h),

                                          // =====================================================
                                          // DATES
                                          // =====================================================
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
                                                              .withOpacity(0.55)
                                                        : AppColors.muted
                                                              .withOpacity(
                                                                0.40,
                                                              ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12.r,
                                                        ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Iconsax.calendar_1,
                                                        size: 16.sp,
                                                        color: AppColors
                                                            .primaryLight,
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
                                                                  'Invoice Date',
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
                                                              text:
                                                                  invoice
                                                                      .date ??
                                                                  "",
                                                              fontSize: 11.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: isDark
                                                                  ? AppColors
                                                                        .darkForeground
                                                                  : AppColors
                                                                        .foreground,
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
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
                                                    color: isDark
                                                        ? AppColors
                                                              .darkBackground
                                                              .withOpacity(0.55)
                                                        : AppColors.muted
                                                              .withOpacity(
                                                                0.40,
                                                              ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12.r,
                                                        ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Iconsax.timer_1,
                                                        size: 16.sp,
                                                        color: isPaid
                                                            ? AppColors
                                                                  .primaryLight
                                                            : AppColors.error,
                                                      ),

                                                      SizedBox(width: 7.w),

                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            CustomText(
                                                              text: 'Due Date',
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
                                                              text:
                                                                  invoice
                                                                      .dueDate ??
                                                                  "",
                                                              fontSize: 11.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: isDark
                                                                  ? AppColors
                                                                        .darkForeground
                                                                  : AppColors
                                                                        .foreground,
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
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

                                          SizedBox(height: 13.h),

                                          // =====================================================
                                          // STATUS + ACTIONS
                                          // =====================================================
                                          Row(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 10.w,
                                                  vertical: 6.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: isPaid
                                                      ? AppColors.primary
                                                            .withOpacity(0.12)
                                                      : AppColors.error
                                                            .withOpacity(0.10),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        20.r,
                                                      ),
                                                  border: Border.all(
                                                    color: isPaid
                                                        ? AppColors.primary
                                                              .withOpacity(0.30)
                                                        : AppColors.error
                                                              .withOpacity(
                                                                0.25,
                                                              ),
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
                                                        color: isPaid
                                                            ? AppColors.primary
                                                            : AppColors.error,
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),

                                                    SizedBox(width: 6.w),

                                                    CustomText(
                                                      text:
                                                          invoice.status ?? "",
                                                      fontSize: 10.5,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: isPaid
                                                          ? AppColors.primary
                                                          : AppColors.error,
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              const Spacer(),

                                              Material(
                                                color: Colors.transparent,
                                                child: InkWell(
                                                  onTap:
                                                      downloadingInvoiceId !=
                                                          null
                                                      ? null
                                                      : () async {
                                                          if (invoice.id ==
                                                                  null ||
                                                              invoice
                                                                  .id!
                                                                  .isEmpty) {
                                                            return;
                                                          }

                                                          // PDF loading start
                                                          setState(() {
                                                            downloadingInvoiceId =
                                                                invoice.id;
                                                          });

                                                          try {
                                                            final detail =
                                                                await invoiceVM
                                                                    .getInvoiceDetailApi(
                                                                      context,
                                                                      invoiceId:
                                                                          invoice
                                                                              .id!,
                                                                    );

                                                            if (!context
                                                                .mounted)
                                                              return;

                                                            if (detail?.success ==
                                                                    true &&
                                                                detail
                                                                        ?.data
                                                                        ?.invoice !=
                                                                    null) {
                                                              await context
                                                                  .read<
                                                                    InvoiceController
                                                                  >()
                                                                  .downloadInvoicePdf(
                                                                    context,
                                                                    detail!,
                                                                  );
                                                            }
                                                          } catch (e) {
                                                            debugPrint(
                                                              'PDF ERROR => $e',
                                                            );

                                                            if (!context
                                                                .mounted)
                                                              return;

                                                            ScaffoldMessenger.of(
                                                              context,
                                                            ).showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  'PDF open failed: $e',
                                                                ),
                                                              ),
                                                            );
                                                          } finally {
                                                            if (mounted) {
                                                              setState(() {
                                                                downloadingInvoiceId =
                                                                    null;
                                                              });
                                                            }
                                                          }
                                                        },
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        11.r,
                                                      ),
                                                  child: Container(
                                                    height: 38.h,
                                                    width: 72.w,
                                                    decoration: BoxDecoration(
                                                      color: AppColors
                                                          .primaryLight
                                                          .withOpacity(0.10),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            11.r,
                                                          ),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .primaryLight
                                                            .withOpacity(0.18),
                                                      ),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        downloadingInvoiceId ==
                                                                invoice.id
                                                            ? SizedBox(
                                                                height: 15.h,
                                                                width: 15.w,
                                                                child: CircularProgressIndicator(
                                                                  strokeWidth:
                                                                      2,
                                                                  color: AppColors
                                                                      .primaryLight,
                                                                ),
                                                              )
                                                            : Icon(
                                                                Iconsax
                                                                    .document_download,
                                                                size: 17.sp,
                                                                color: AppColors
                                                                    .primaryLight,
                                                              ),

                                                        SizedBox(width: 5.w),

                                                        CustomText(
                                                          text:
                                                              downloadingInvoiceId ==
                                                                  invoice.id
                                                              ? 'Loading...'
                                                              : 'PDF',
                                                          fontSize: 11.5,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: AppColors
                                                              .primaryLight,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              SizedBox(width: 7.w),
                                              Material(
                                                color: Colors.transparent,
                                                child: InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                      context: context,
                                                      barrierDismissible: true,
                                                      builder: (dialogContext) {
                                                        final bool isDark =
                                                            Theme.of(
                                                              dialogContext,
                                                            ).brightness ==
                                                            Brightness.dark;

                                                        return AlertDialog(
                                                          backgroundColor:
                                                              isDark
                                                              ? AppColors
                                                                    .darkCard
                                                              : AppColors.card,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  22.r,
                                                                ),
                                                          ),
                                                          contentPadding:
                                                              EdgeInsets.fromLTRB(
                                                                20.w,
                                                                22.h,
                                                                20.w,
                                                                18.h,
                                                              ),
                                                          content: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              // Delete Icon
                                                              Container(
                                                                height: 58.h,
                                                                width: 58.w,
                                                                decoration: BoxDecoration(
                                                                  color: AppColors
                                                                      .error
                                                                      .withOpacity(
                                                                        0.10,
                                                                      ),
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  border: Border.all(
                                                                    color: AppColors
                                                                        .errorLight
                                                                        .withOpacity(
                                                                          0.20,
                                                                        ),
                                                                  ),
                                                                ),
                                                                child: Icon(
                                                                  Iconsax.trash,
                                                                  color: AppColors
                                                                      .errorLight,
                                                                  size: 26.sp,
                                                                ),
                                                              ),

                                                              SizedBox(
                                                                height: 16.h,
                                                              ),

                                                              // Title
                                                              Text(
                                                                'Delete Customer?',
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style: TextStyle(
                                                                  fontSize:
                                                                      18.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                  color: isDark
                                                                      ? AppColors
                                                                            .darkForeground
                                                                      : AppColors
                                                                            .foreground,
                                                                ),
                                                              ),

                                                              SizedBox(
                                                                height: 8.h,
                                                              ),

                                                              Text(
                                                                'Are you sure you want to delete this customer? '
                                                                'This action cannot be undone.',
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style: TextStyle(
                                                                  fontSize:
                                                                      12.5.sp,
                                                                  height: 1.5,
                                                                  color: isDark
                                                                      ? AppColors
                                                                            .darkMutedForeground
                                                                      : AppColors
                                                                            .mutedForeground,
                                                                ),
                                                              ),

                                                              SizedBox(
                                                                height: 22.h,
                                                              ),

                                                              Row(
                                                                children: [
                                                                  Expanded(
                                                                    child: SizedBox(
                                                                      height:
                                                                          44.h,
                                                                      child: OutlinedButton(
                                                                        onPressed: () {
                                                                          Navigator.pop(
                                                                            dialogContext,
                                                                          );
                                                                        },
                                                                        style: OutlinedButton.styleFrom(
                                                                          side: BorderSide(
                                                                            color:
                                                                                isDark
                                                                                ? AppColors.darkGreyDark
                                                                                : AppColors.border,
                                                                          ),
                                                                          shape: RoundedRectangleBorder(
                                                                            borderRadius: BorderRadius.circular(
                                                                              12.r,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        child: Text(
                                                                          'Cancel',
                                                                          style: TextStyle(
                                                                            fontSize:
                                                                                13.sp,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            color:
                                                                                isDark
                                                                                ? AppColors.darkForeground
                                                                                : AppColors.foreground,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),

                                                                  SizedBox(
                                                                    width: 10.w,
                                                                  ),

                                                                  Expanded(
                                                                    child: SizedBox(
                                                                      height:
                                                                          44.h,
                                                                      child: ElevatedButton(
                                                                        onPressed: () async {
                                                                          Navigator.pop(
                                                                            dialogContext,
                                                                          );

                                                                          await context
                                                                              .read<
                                                                                InvoiceController
                                                                              >()
                                                                              .deleteInvoiceAPi(
                                                                                context,
                                                                                customerId: invoice.id,
                                                                              );

                                                                          await invoiceVM.getInvoicesAPi(
                                                                            context,
                                                                          );
                                                                        },
                                                                        style: ElevatedButton.styleFrom(
                                                                          elevation:
                                                                              0,
                                                                          backgroundColor:
                                                                              AppColors.error,
                                                                          foregroundColor:
                                                                              AppColors.white,
                                                                          shape: RoundedRectangleBorder(
                                                                            borderRadius: BorderRadius.circular(
                                                                              12.r,
                                                                            ),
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
                                                                            SizedBox(
                                                                              width: 6.w,
                                                                            ),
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
                                                      BorderRadius.circular(
                                                        11.r,
                                                      ),
                                                  child: Container(
                                                    height: 40.h,
                                                    width: 40.w,
                                                    decoration: BoxDecoration(
                                                      color: AppColors.error
                                                          .withOpacity(0.10),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            11.r,
                                                          ),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .errorLight
                                                            .withOpacity(0.22),
                                                      ),
                                                    ),
                                                    child: Icon(
                                                      Iconsax.trash,
                                                      size: 18.sp,
                                                      color:
                                                          AppColors.errorLight,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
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
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceTypeTab({required String title, required int index}) {
    final isSelected = selectedInvoiceType == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedInvoiceType = index;
          });
        },
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.darkBackground : Colors.transparent,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: CustomText(
            text: title,
            fontSize: 14.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? AppColors.darkForeground
                : AppColors.mutedForeground,
          ),
        ),
      ),
    );
  }
}
