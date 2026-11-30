import 'dart:convert';
import 'dart:io';

import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/GetInvoiceDetailModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/company_deatils_molde.dart'
    as company;
import 'package:fattura_book_new_15_aug/scr/data/repository/company_repository.dart';
import 'package:fattura_book_new_15_aug/scr/screen/InvoicePdfService.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _FileService implements BaseDioServices {
  final String field;
  _FileService(this.field);

  @override
  Future<Map<String, dynamic>> get(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    expect(queryParameters, {
      'path': 'company/other/header.png',
      'format': 'base64',
    });
    return {
      'success': true,
      'data': {field: 'aW1hZ2U='},
    };
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final field in ['data_base64', 'base64']) {
    testWidgets('File API reads $field for image preview and PDF', (
      tester,
    ) async {
      late BuildContext context;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (value) {
              context = value;
              return const SizedBox();
            },
          ),
        ),
      );
      final repository = CompanyRepository(services: _FileService(field));
      expect(
        await repository.getFileBase64Repository(
          'company/other/header.png',
          context,
        ),
        'aW1hZ2U=',
      );
    });
  }

  testWidgets('PDF embeds header and signature with safe invoice filename', (
    tester,
  ) async {
    final directory = (await tester.runAsync(
      () => Directory.systemTemp.createTemp('invoice_pdf_test_'),
    ))!;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => directory.path,
    );
    addTearDown(() async {
      messenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        null,
      );
      await directory.delete(recursive: true);
    });
    // A valid PNG supplied to both image slots.
    final image = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=',
    );
    await tester.runAsync(() async {
      final file = await InvoicePdfService.generateAndDownloadInvoicePdf(
        invoiceModel: GetInvoiceDetailModel.fromJson({
          'data': {
            'invoice': {'number': 'INV/2026/001', 'total': 100},
            'items': [],
            'payments': [],
          },
        }),
        company: company.Data(companyName: 'Example Company'),
        letterheadBytes: image,
        signatureBytes: image,
        openAfterSave: false,
      );
      expect(file.path, '${directory.path}/INV_2026_001.pdf');
      final bytes = await file.readAsBytes();
      expect(ascii.decode(bytes.take(5).toList()), '%PDF-');
      expect(RegExp(r'/Subtype\s*/Image').allMatches(latin1.decode(bytes)).length, greaterThanOrEqualTo(2));
    });
  });
}
