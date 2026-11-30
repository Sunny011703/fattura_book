import 'dart:typed_data';
import 'package:fattura_book_new_15_aug/scr/data/model/company_deatils_molde.dart'
    as company_model;
import 'dart:io';

import 'package:fattura_book_new_15_aug/scr/data/model/GetInvoiceDetailModel.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class InvoicePdfService {
  static Future<File> generateAndDownloadInvoicePdf({
    required GetInvoiceDetailModel invoiceModel,
    required company_model.Data company,
    Uint8List? letterheadBytes,
    Uint8List? signatureBytes,
    bool openAfterSave = true,
  }) async {
    final invoice = invoiceModel.data?.invoice;

    if (invoice == null) {
      throw Exception("Invoice data not found");
    }

    final letterhead = letterheadBytes == null
        ? null
        : pw.MemoryImage(letterheadBytes);
    final signature = signatureBytes == null
        ? null
        : pw.MemoryImage(signatureBytes);
    final companyName = company.companyName?.trim();

    final items = invoiceModel.data?.items ?? [];
    final payments = invoiceModel.data?.payments ?? [];

    final regularFont = pw.Font.ttf(
      await rootBundle.load(
        'assets/fonts/Roboto/Roboto/static/Roboto-Regular.ttf',
      ),
    );

    final boldFont = pw.Font.ttf(
      await rootBundle.load(
        'assets/fonts/Roboto/Roboto/static/Roboto-Bold.ttf',
      ),
    );


    final pdf = pw.Document(
      theme: pw.ThemeData.withFont(base: regularFont, bold: boldFont),
    );

    final primaryColor = PdfColor.fromHex('#2448B8');
    final lightBlue = PdfColor.fromHex('#EEF2FF');
    final borderColor = PdfColor.fromHex('#D4D8E2');
    final textColor = PdfColor.fromHex('#20242B');
    final mutedColor = PdfColor.fromHex('#667085');

  

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,

        margin: const pw.EdgeInsets.fromLTRB(28, 24, 28, 30),

        header: letterhead == null
            ? null
            : (context) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 12),
                child: pw.Image(
                  letterhead,
                  width: 539,
                  height: 100,
                  fit: pw.BoxFit.contain,
                ),
              ),
        footer: (context) {
          return pw.Column(
            children: [
              pw.SizedBox(height: 8),
              pw.Divider(color: borderColor, thickness: 0.5),

              pw.SizedBox(height: 4),

              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Powered by FatturaBook',
                    style: pw.TextStyle(fontSize: 7, color: mutedColor),
                  ),

                  pw.Text(
                    'Page ${context.pageNumber} of ${context.pagesCount}',
                    style: pw.TextStyle(fontSize: 7, color: mutedColor),
                  ),
                ],
              ),
            ],
          );
        },

        build: (context) {
          return [
            pw.Center(
              child: pw.Column(
                children: [
                  pw.Text(
                    companyName?.isNotEmpty == true ? companyName! : '-',
                    style: pw.TextStyle(
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),

                  pw.SizedBox(height: 3),

                  pw.Text(
                    'Tax Invoice',
                    style: pw.TextStyle(fontSize: 9, color: mutedColor),
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 14),

            pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.symmetric(vertical: 7),
              color: primaryColor,
              child: pw.Center(
                child: pw.Text(
                  'TAX INVOICE',
                  style: pw.TextStyle(
                    color: PdfColors.white,
                    fontSize: 13,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
            ),

            pw.SizedBox(height: 10),

            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // SUPPLIER
                pw.Expanded(
                  child: _sectionBox(
                    title: 'SUPPLIER DETAILS',
                    primaryColor: primaryColor,
                    lightColor: lightBlue,
                    borderColor: borderColor,
                    children: [
                      _infoRow(
                        'Company',
                        companyName?.isNotEmpty == true ? companyName! : '-',
                        textColor,
                      ),
                      _infoRow(
                        'Address',
                        company.companyAddress ?? '-',
                        textColor,
                      ),
                      _infoRow('GSTIN', company.gstin ?? '-', textColor),
                      _infoRow('PAN', company.pan ?? '-', textColor),
                      _infoRow(
                        'Contact',
                        company.companyPhone ?? '-',
                        textColor,
                      ),
                      _infoRow('Email', company.companyEmail ?? '-', textColor),
                    ],
                  ),
                ),

                pw.SizedBox(width: 10),

                // INVOICE DETAILS
                pw.Expanded(
                  child: _sectionBox(
                    title: 'INVOICE DETAILS',
                    primaryColor: primaryColor,
                    lightColor: lightBlue,
                    borderColor: borderColor,
                    children: [
                      _infoRow('Invoice No.', invoice.number ?? '-', textColor),
                      _infoRow('Invoice Date', invoice.date ?? '-', textColor),
                      _infoRow('Due Date', invoice.dueDate ?? '-', textColor),
                      _infoRow('Type', invoice.type ?? '-', textColor),
                      _infoRow('Status', invoice.status ?? '-', textColor),
                      _infoRow('Source', invoice.source ?? '-', textColor),
                    ],
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 12),

            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // BILL TO
                pw.Expanded(
                  child: _sectionBox(
                    title: 'BILL TO',
                    primaryColor: primaryColor,
                    lightColor: lightBlue,
                    borderColor: borderColor,
                    children: [
                      pw.Text(
                        invoice.partyNameSnapshot ?? '-',
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontWeight: pw.FontWeight.bold,
                          color: textColor,
                        ),
                      ),

                      pw.SizedBox(height: 5),

                      _infoRow(
                        'Party Kind',
                        invoice.partyKind ?? '-',
                        textColor,
                      ),

                      _infoRow('Party ID', invoice.partyId ?? '-', textColor),
                    ],
                  ),
                ),

                pw.SizedBox(width: 10),

                // SHIP TO
                pw.Expanded(
                  child: _sectionBox(
                    title: 'SHIP TO (CONSIGNEE)',
                    primaryColor: primaryColor,
                    lightColor: lightBlue,
                    borderColor: borderColor,
                    children: [
                      pw.Text(
                        invoice.partyNameSnapshot ?? '-',
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontWeight: pw.FontWeight.bold,
                          color: textColor,
                        ),
                      ),

                      pw.SizedBox(height: 5),

                      _infoRow(
                        'Party Kind',
                        invoice.partyKind ?? '-',
                        textColor,
                      ),

                      _infoRow('Same as billing', 'Yes', textColor),
                    ],
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 15),

            pw.Text(
              'DESCRIPTION OF GOODS / SERVICES',
              style: pw.TextStyle(
                fontSize: 9,
                fontWeight: pw.FontWeight.bold,
                color: primaryColor,
              ),
            ),

            pw.SizedBox(height: 6),

            pw.Table(
              border: pw.TableBorder.all(color: borderColor, width: 0.6),

              columnWidths: const {
                0: pw.FixedColumnWidth(25),
                1: pw.FlexColumnWidth(2.8),
                2: pw.FlexColumnWidth(1.1),
                3: pw.FlexColumnWidth(0.8),
                4: pw.FlexColumnWidth(1.2),
                5: pw.FlexColumnWidth(1.4),
                6: pw.FlexColumnWidth(1.0),
                7: pw.FlexColumnWidth(1.35),
              },

              children: [
                // HEADER
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: primaryColor),
                  children: [
                    _tableHeader('#'),
                    _tableHeader('Description of Goods / Services'),
                    _tableHeader('HSN/SAC'),
                    _tableHeader('Qty'),
                    _tableHeader('Rate'),
                    _tableHeader('Taxable'),
                    _tableHeader('GST %'),
                    _tableHeader('GST Amt'),
                  ],
                ),

                // DATA
                ...items.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;

                  final gstAmount =
                      (item.amount ?? 0) * ((item.gstRate ?? 0) / 100);

                  return pw.TableRow(
                    children: [
                      _tableCell('${index + 1}'),

                      _tableCell(item.description ?? '-'),

                      _tableCell(item.hsnCode ?? '-'),

                      _tableCell(_number(item.quantity)),

                      _tableCell(_money(item.rate)),

                      _tableCell(_money(item.amount)),

                      _tableCell('${_number(item.gstRate)}%'),

                      _tableCell(_money(gstAmount)),
                    ],
                  );
                }),
              ],
            ),

            pw.SizedBox(height: 12),

            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // TAX SUMMARY
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'TAX SUMMARY',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),

                      pw.SizedBox(height: 5),

                      pw.Table(
                        border: pw.TableBorder.all(
                          color: borderColor,
                          width: 0.6,
                        ),
                        children: [
                          pw.TableRow(
                            decoration: pw.BoxDecoration(color: lightBlue),
                            children: [
                              _tableHeaderBlue('Taxable Value', primaryColor),
                              _tableHeaderBlue('GST Rate', primaryColor),
                              _tableHeaderBlue('Tax Amount', primaryColor),
                            ],
                          ),

                          ...items.map((item) {
                            final gstAmount =
                                (item.amount ?? 0) *
                                ((item.gstRate ?? 0) / 100);

                            return pw.TableRow(
                              children: [
                                _tableCell(_money(item.amount)),
                                _tableCell('${_number(item.gstRate)}%'),
                                _tableCell(_money(gstAmount)),
                              ],
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),

                pw.SizedBox(width: 18),

                // TOTAL
                pw.SizedBox(
                  width: 185,
                  child: pw.Column(
                    children: [
                      _amountRow('Taxable value', _money(invoice.taxable)),

                      _amountRow('CGST', _money(invoice.cgst)),

                      _amountRow('SGST', _money(invoice.sgst)),

                      _amountRow('IGST', _money(invoice.igst)),

                      pw.SizedBox(height: 3),

                      pw.Divider(color: borderColor),

                      pw.SizedBox(height: 3),

                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text(
                            'Grand Total',
                            style: pw.TextStyle(
                              fontSize: 11,
                              fontWeight: pw.FontWeight.bold,
                              color: textColor,
                            ),
                          ),

                          pw.Text(
                            'Rs. ${_money(invoice.total)}',
                            style: pw.TextStyle(
                              fontSize: 11.5,
                              fontWeight: pw.FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 8),

            pw.Text(
              'Amount in words: '
              '${_amountInWords(invoice.total ?? 0)} Only',
              style: pw.TextStyle(
                fontSize: 8.5,
                fontStyle: pw.FontStyle.italic,
                fontWeight: pw.FontWeight.bold,
                color: textColor,
              ),
            ),

            pw.SizedBox(height: 15),

            if (payments.isNotEmpty)
              _sectionBox(
                title: 'PAYMENT DETAILS',
                primaryColor: primaryColor,
                lightColor: lightBlue,
                borderColor: borderColor,
                children: [
                  ...payments.map((payment) {
                    return pw.Column(
                      children: [
                        _infoRow('Payment ID', payment.id ?? '-', textColor),

                        _infoRow(
                          'Amount',
                          'Rs. ${_money(payment.amount)}',
                          textColor,
                        ),

                        _infoRow('Method', payment.method ?? '-', textColor),

                        _infoRow(
                          'Reference',
                          payment.reference ?? '-',
                          textColor,
                        ),

                        _infoRow('Paid At', payment.paidAt ?? '-', textColor),

                        _infoRow('Notes', payment.notes ?? '-', textColor),
                      ],
                    );
                  }),

                  pw.SizedBox(height: 3),

                  _infoRow(
                    'Total Paid',
                    'Rs. ${_money(invoice.paid)}',
                    textColor,
                  ),

                  _infoRow(
                    'Outstanding',
                    'Rs. ${_money(invoice.outstanding)}',
                    textColor,
                  ),
                ],
              ),

            pw.SizedBox(height: 15),

            _sectionBox(
              title: 'DECLARATION / REMARKS',
              primaryColor: primaryColor,
              lightColor: lightBlue,
              borderColor: borderColor,
              children: [
                pw.Text(
                  invoice.notes?.isNotEmpty == true
                      ? invoice.notes!
                      : 'Certified that the particulars given '
                            'above are true and correct and the '
                            'amount indicated represents the price '
                            'actually charged.',
                  style: pw.TextStyle(fontSize: 8, color: textColor),
                ),
              ],
            ),

            pw.SizedBox(height: 28),


            pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Column(
                children: [
                  if (signature != null)
                    pw.Image(
                      signature,
                      width: 140,
                      height: 55,
                      fit: pw.BoxFit.contain,
                    ),
                  if (company.authorisedSignatoryName?.trim().isNotEmpty ==
                      true)
                    pw.Text(
                      company.authorisedSignatoryName!,
                      style: pw.TextStyle(fontSize: 8, color: textColor),
                    ),
                  if (company.authorisedSignatoryDesignation
                          ?.trim()
                          .isNotEmpty ==
                      true)
                    pw.Text(
                      company.authorisedSignatoryDesignation!,
                      style: pw.TextStyle(fontSize: 8, color: mutedColor),
                    ),
                  pw.SizedBox(
                    width: 150,
                    child: pw.Divider(color: borderColor),
                  ),

                  pw.Text(
                    'Authorised Signatory',
                    style: pw.TextStyle(fontSize: 8, color: mutedColor),
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 18),

            pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Text(
                'Powered by FatturaBook',
                style: pw.TextStyle(
                  fontSize: 7,
                  color: primaryColor,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
          ];
        },
      ),
    );

    final directory = await getApplicationDocumentsDirectory();

    final rawName = invoice.number?.trim().isNotEmpty == true
        ? invoice.number!
        : invoice.id ?? 'invoice';
    final safeName = rawName.replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1F]'), '_');
    final fileName = '$safeName.pdf';

    final file = File('${directory.path}/$fileName');

    final pdfBytes = await pdf.save();

    await file.writeAsBytes(pdfBytes, flush: true);

    if (!openAfterSave) return file;
    final openResult = await OpenFilex.open(file.path, type: 'application/pdf');
    if (openResult.type != ResultType.done) {
      throw Exception(
        'PDF saved at ${file.path}, but could not open: ${openResult.message}',
      );
    }

    return file;
  }

  static pw.Widget _sectionBox({
    required String title,
    required PdfColor primaryColor,
    required PdfColor lightColor,
    required PdfColor borderColor,
    required List<pw.Widget> children,
  }) {
    return pw.Container(
      width: double.infinity,
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: borderColor, width: 0.6),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.symmetric(horizontal: 7, vertical: 5),
            color: lightColor,
            child: pw.Text(
              title,
              style: pw.TextStyle(
                fontSize: 8.5,
                fontWeight: pw.FontWeight.bold,
                color: primaryColor,
              ),
            ),
          ),

          pw.Padding(
            padding: const pw.EdgeInsets.all(8),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _infoRow(String title, String value, PdfColor textColor) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 3),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 72,
            child: pw.Text(
              title,
              style: pw.TextStyle(fontSize: 7.5, color: PdfColors.grey700),
            ),
          ),

          pw.Expanded(
            child: pw.Text(
              value,
              style: pw.TextStyle(fontSize: 7.5, color: textColor),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _tableHeader(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: pw.TextStyle(
          fontSize: 6.5,
          color: PdfColors.white,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  static pw.Widget _tableHeaderBlue(String text, PdfColor color) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: pw.TextStyle(
          fontSize: 6.5,
          color: color,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  static pw.Widget _tableCell(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: const pw.TextStyle(fontSize: 7),
      ),
    );
  }

  static pw.Widget _amountRow(String title, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 3),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(title, style: const pw.TextStyle(fontSize: 8.5)),

          pw.Text(
            'Rs. $value',
            style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold),
          ),
        ],
      ),
    );
  }

  static String _money(double? value) {
    if (value == null) {
      return '0.00';
    }

    return value.toStringAsFixed(2);
  }

  static String _number(double? value) {
    if (value == null) {
      return '0';
    }

    if (value % 1 == 0) {
      return value.toInt().toString();
    }

    return value.toString();
  }

  static String _amountInWords(double amount) {
    final number = amount.round();

    if (number == 0) {
      return 'Zero Rupees';
    }

    return '${_convertNumber(number)} Rupees';
  }

  static String _convertNumber(int number) {
    if (number < 20) {
      return _ones[number];
    }

    if (number < 100) {
      return '${_tens[number ~/ 10]}'
          '${number % 10 != 0 ? ' ${_ones[number % 10]}' : ''}';
    }

    if (number < 1000) {
      return '${_ones[number ~/ 100]} Hundred'
          '${number % 100 != 0 ? ' ${_convertNumber(number % 100)}' : ''}';
    }

    if (number < 100000) {
      return '${_convertNumber(number ~/ 1000)} Thousand'
          '${number % 1000 != 0 ? ' ${_convertNumber(number % 1000)}' : ''}';
    }

    if (number < 10000000) {
      return '${_convertNumber(number ~/ 100000)} Lakh'
          '${number % 100000 != 0 ? ' ${_convertNumber(number % 100000)}' : ''}';
    }

    return '${_convertNumber(number ~/ 10000000)} Crore'
        '${number % 10000000 != 0 ? ' ${_convertNumber(number % 10000000)}' : ''}';
  }

  static const List<String> _ones = [
    'Zero',
    'One',
    'Two',
    'Three',
    'Four',
    'Five',
    'Six',
    'Seven',
    'Eight',
    'Nine',
    'Ten',
    'Eleven',
    'Twelve',
    'Thirteen',
    'Fourteen',
    'Fifteen',
    'Sixteen',
    'Seventeen',
    'Eighteen',
    'Nineteen',
  ];

  static const List<String> _tens = [
    '',
    '',
    'Twenty',
    'Thirty',
    'Forty',
    'Fifty',
    'Sixty',
    'Seventy',
    'Eighty',
    'Ninety',
  ];
}
