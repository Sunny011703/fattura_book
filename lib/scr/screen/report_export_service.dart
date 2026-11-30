import 'dart:io';
import 'dart:typed_data';

import 'package:excel_community/excel_community.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:fattura_book_new_15_aug/scr/data/model/get_recent_invoice_model.dart'
as invoice_model;

class ReportExportService {
  // ============================================================
  // DIRECTORY
  // ============================================================

  static Future<Directory> _getDirectory() async {
    return await getApplicationDocumentsDirectory();
  }

  // ============================================================
  // FILE NAME
  // ============================================================

  static String _fileName(String title) {
    return title
        .trim()
        .replaceAll(' ', '_')
        .replaceAll('-', '_') +
        '_${DateTime.now().millisecondsSinceEpoch}';
  }

  // ============================================================
  // DATE
  // ============================================================

  static String formatDate(String? value) {
    if (value == null || value.isEmpty) {
      return '-';
    }

    try {
      final date = DateTime.parse(value);

      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];

      return '${date.day.toString().padLeft(2, '0')} '
          '${months[date.month - 1]} '
          '${date.year}';
    } catch (_) {
      return value;
    }
  }

  // ============================================================
  // AMOUNT
  // ============================================================

  static String amount(double? value) {
    return (value ?? 0).toStringAsFixed(2);
  }

  // ============================================================
  // GST
  // ============================================================

  static double gst(invoice_model.Data invoice) {
    return (invoice.cgst ?? 0) +
        (invoice.sgst ?? 0) +
        (invoice.igst ?? 0);
  }

  // ============================================================
  // GENERATED DATE
  // ============================================================

  static String generatedDate() {
    final now = DateTime.now();

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${now.day.toString().padLeft(2, '0')} '
        '${months[now.month - 1]} '
        '${now.year}, '
        '${now.hour.toString().padLeft(2, '0')}:'
        '${now.minute.toString().padLeft(2, '0')}';
  }

  // ============================================================
  // PDF HEADERS
  // ============================================================

  static List<String> _pdfHeaders(String reportTitle) {
    switch (reportTitle) {
      case 'Sales Register':
        return [
          'Invoice',
          'Date',
          'Customer',
          'Taxable',
          'CGST',
          'SGST',
          'IGST',
          'Total',
          'Status',
        ];

      case 'Purchase Register':
        return [
          'Bill',
          'Date',
          'Vendor',
          'Taxable',
          'CGST',
          'SGST',
          'IGST',
          'Total',
          'Status',
        ];

      case 'Outstanding Report':
        return [
          'Invoice',
          'Type',
          'Party',
          'Date',
          'Due',
          'Total',
          'Outstanding',
          'Status',
        ];

      case 'Customer Outstanding':
        return [
          'Invoice',
          'Customer',
          'Date',
          'Due',
          'Total',
          'Outstanding',
          'Status',
        ];

      case 'Vendor Outstanding':
        return [
          'Bill',
          'Vendor',
          'Date',
          'Due',
          'Total',
          'Outstanding',
          'Status',
        ];

      case 'Ageing Report':
        return [
          'Invoice',
          'Party',
          'Date',
          'Due',
          'Outstanding',
          'Status',
        ];

      case 'Payment History':
        return [
          'Invoice',
          'Party',
          'Date',
          'Paid',
          'Status',
        ];

      case 'Monthly Summary':
        return [
          'Invoice',
          'Type',
          'Party',
          'Date',
          'Taxable',
          'GST',
          'Total',
          'Paid',
          'Outstanding',
          'Status',
        ];

      default:
        return [
          'Invoice',
          'Date',
          'Party',
          'Total',
          'Status',
        ];
    }
  }

  // ============================================================
  // REPORT ROWS
  // ============================================================

  static List<List<String>> _reportRows(
      String reportTitle,
      List<invoice_model.Data> invoices,
      ) {
    switch (reportTitle) {
    // ----------------------------------------------------------
    // SALES
    // ----------------------------------------------------------

      case 'Sales Register':
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            formatDate(invoice.date),
            invoice.partyNameSnapshot ?? '-',
            amount(invoice.taxable),
            amount(invoice.cgst),
            amount(invoice.sgst),
            amount(invoice.igst),
            amount(invoice.total),
            invoice.status ?? '-',
          ];
        }).toList();

    // ----------------------------------------------------------
    // PURCHASE
    // ----------------------------------------------------------

      case 'Purchase Register':
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            formatDate(invoice.date),
            invoice.partyNameSnapshot ?? '-',
            amount(invoice.taxable),
            amount(invoice.cgst),
            amount(invoice.sgst),
            amount(invoice.igst),
            amount(invoice.total),
            invoice.status ?? '-',
          ];
        }).toList();

    // ----------------------------------------------------------
    // OUTSTANDING
    // ----------------------------------------------------------

      case 'Outstanding Report':
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            invoice.type ?? '-',
            invoice.partyNameSnapshot ?? '-',
            formatDate(invoice.date),
            formatDate(invoice.dueDate),
            amount(invoice.total),
            amount(invoice.outstanding),
            invoice.status ?? '-',
          ];
        }).toList();

    // ----------------------------------------------------------
    // CUSTOMER OUTSTANDING
    // ----------------------------------------------------------

      case 'Customer Outstanding':
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            invoice.partyNameSnapshot ?? '-',
            formatDate(invoice.date),
            formatDate(invoice.dueDate),
            amount(invoice.total),
            amount(invoice.outstanding),
            invoice.status ?? '-',
          ];
        }).toList();

    // ----------------------------------------------------------
    // VENDOR OUTSTANDING
    // ----------------------------------------------------------

      case 'Vendor Outstanding':
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            invoice.partyNameSnapshot ?? '-',
            formatDate(invoice.date),
            formatDate(invoice.dueDate),
            amount(invoice.total),
            amount(invoice.outstanding),
            invoice.status ?? '-',
          ];
        }).toList();

    // ----------------------------------------------------------
    // AGEING
    // ----------------------------------------------------------

      case 'Ageing Report':
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            invoice.partyNameSnapshot ?? '-',
            formatDate(invoice.date),
            formatDate(invoice.dueDate),
            amount(invoice.outstanding),
            invoice.status ?? '-',
          ];
        }).toList();

    // ----------------------------------------------------------
    // PAYMENT HISTORY
    // ----------------------------------------------------------

      case 'Payment History':
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            invoice.partyNameSnapshot ?? '-',
            formatDate(invoice.date),
            amount(invoice.paid),
            invoice.status ?? '-',
          ];
        }).toList();

    // ----------------------------------------------------------
    // MONTHLY SUMMARY
    // ----------------------------------------------------------

      case 'Monthly Summary':
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            invoice.type ?? '-',
            invoice.partyNameSnapshot ?? '-',
            formatDate(invoice.date),
            amount(invoice.taxable),
            amount(gst(invoice)),
            amount(invoice.total),
            amount(invoice.paid),
            amount(invoice.outstanding),
            invoice.status ?? '-',
          ];
        }).toList();

    // ----------------------------------------------------------
    // DEFAULT
    // ----------------------------------------------------------

      default:
        return invoices.map((invoice) {
          return [
            invoice.number ?? '-',
            formatDate(invoice.date),
            invoice.partyNameSnapshot ?? '-',
            amount(invoice.total),
            invoice.status ?? '-',
          ];
        }).toList();
    }
  }

  // ============================================================
  // PDF
  // ============================================================

  static Future<File> generatePdf({
    required String reportTitle,
    required List<invoice_model.Data> invoices,
  }) async {
    try {
      // ----------------------------------------------------------
      // ROBOTO FONT
      // ----------------------------------------------------------

      final regularFontData = await rootBundle.load(
        'assets/fonts/Roboto/Roboto/static/Roboto-Regular.ttf',
      );

      final boldFontData = await rootBundle.load(
        'assets/fonts/Roboto/Roboto/static/Roboto-Bold.ttf',
      );

      final regularFont = pw.Font.ttf(
        regularFontData,
      );

      final boldFont = pw.Font.ttf(
        boldFontData,
      );

      final pdf = pw.Document(
        theme: pw.ThemeData.withFont(
          base: regularFont,
          bold: boldFont,
        ),
      );

      final headers = _pdfHeaders(
        reportTitle,
      );

      final rows = _reportRows(
        reportTitle,
        invoices,
      );

      // ----------------------------------------------------------
      // PDF PAGE
      // ----------------------------------------------------------

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.landscape,

          margin: const pw.EdgeInsets.all(28),

          build: (context) {
            return [
              // TITLE
              pw.Text(
                reportTitle,
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 6),

              pw.Text(
                'Generated ${generatedDate()} · FatturaBook',
                style: const pw.TextStyle(
                  fontSize: 9,
                  color: PdfColors.grey600,
                ),
              ),

              pw.SizedBox(height: 18),

              // TABLE
              pw.TableHelper.fromTextArray(
                headers: headers,
                data: rows,

                border: pw.TableBorder.all(
                  color: PdfColors.grey400,
                  width: 0.5,
                ),

                headerStyle: pw.TextStyle(
                  fontSize: 8,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white,
                ),

                headerDecoration:
                const pw.BoxDecoration(
                  color: PdfColors.blue,
                ),

                cellStyle: const pw.TextStyle(
                  fontSize: 7.5,
                ),

                cellPadding:
                const pw.EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 6,
                ),

                cellAlignment:
                pw.Alignment.centerLeft,

                headerAlignment:
                pw.Alignment.centerLeft,
              ),

              pw.SizedBox(height: 15),

              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text(
                  'Total Records: ${invoices.length}',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight:
                    pw.FontWeight.bold,
                  ),
                ),
              ),
            ];
          },
        ),
      );

      // ----------------------------------------------------------
      // SAVE
      // ----------------------------------------------------------

      final directory =
      await _getDirectory();

      final path =
          '${directory.path}/${_fileName(reportTitle)}.pdf';

      final file = File(path);

      final bytes = await pdf.save();

      await file.writeAsBytes(
        bytes,
        flush: true,
      );

      return file;
    } catch (e) {
      throw Exception(
        'PDF generate error: $e',
      );
    }
  }

  // ============================================================
  // EXCEL
  // ============================================================

  static Future<File> generateExcel({
    required String reportTitle,
    required List<invoice_model.Data> invoices,
  }) async {
    try {
      final excel = Excel.createExcel();

      final sheetName = reportTitle.length > 31
          ? reportTitle.substring(0, 31)
          : reportTitle;

      final sheet = excel[sheetName];

      final headers =
      _pdfHeaders(reportTitle);

      final rows = _reportRows(
        reportTitle,
        invoices,
      );

      // ----------------------------------------------------------
      // HEADER
      // ----------------------------------------------------------

      sheet.appendRow(
        headers.map((header) {
          return TextCellValue(header);
        }).toList(),
      );

      // ----------------------------------------------------------
      // DATA
      // ----------------------------------------------------------

      for (final row in rows) {
        sheet.appendRow(
          row.map((value) {
            return TextCellValue(value);
          }).toList(),
        );
      }

      // ----------------------------------------------------------
      // SAVE
      // ----------------------------------------------------------

      final bytes = excel.save();

      if (bytes == null) {
        throw Exception(
          'Excel file generate nahi hui',
        );
      }

      final directory =
      await _getDirectory();

      final path =
          '${directory.path}/${_fileName(reportTitle)}.xlsx';

      final file = File(path);

      await file.writeAsBytes(
        Uint8List.fromList(bytes),
        flush: true,
      );

      return file;
    } catch (e) {
      throw Exception(
        'Excel generate error: $e',
      );
    }
  }
}