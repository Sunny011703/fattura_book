
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'package:fattura_book_new_15_aug/scr/data/controller/invoice_controller.dart';
import 'package:fattura_book_new_15_aug/scr/screen/new_purchase_invoice_screen.dart';

class InvoiceUploadHelper {
  static bool _isUploading = false;

  static Future<void> chooseAndExtract(
      BuildContext context,
      String invoiceType,
      ) async {
    if (_isUploading) return;

    final String? source = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Upload Invoice',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                ListTile(
                  leading: const Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.blue,
                  ),
                  title: const Text('Camera'),
                  subtitle: const Text('Capture invoice photo'),
                  onTap: () {
                    Navigator.pop(sheetContext, 'camera');
                  },
                ),

                ListTile(
                  leading: const Icon(
                    Icons.picture_as_pdf_outlined,
                    color: Colors.red,
                  ),
                  title: const Text('Select PDF'),
                  subtitle: const Text('Choose invoice PDF'),
                  onTap: () {
                    Navigator.pop(sheetContext, 'pdf');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );

    if (source == null || !context.mounted) return;

    _isUploading = true;

    try {
      late final List<int> bytes;
      late final String filename;
      late final String mimeType;

      // ==========================================
      // CAMERA
      // ==========================================

      if (source == 'camera') {
        final XFile? photo = await ImagePicker().pickImage(
          source: ImageSource.camera,
          imageQuality: 85,
        );

        if (photo == null) return;

        bytes = await photo.readAsBytes();

        final String name = photo.name.toLowerCase();

        if (name.endsWith('.png')) {
          filename = photo.name;
          mimeType = 'image/png';
        } else if (
        name.endsWith('.jpg') ||
            name.endsWith('.jpeg')) {
          filename = photo.name;
          mimeType = 'image/jpeg';
        } else {
          filename = 'invoice.jpg';
          mimeType = 'image/jpeg';
        }
      }

      // ==========================================
      // PDF FILE PICKER
      // ==========================================

      else {
        final List<PlatformFile> result =
        await FilePicker.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['pdf'],
        );

        if (result.isEmpty) return;

        final PlatformFile file = result.first;

        if (file.path == null || file.path!.isEmpty) {
          throw Exception('PDF file path not available');
        }

        final File pdfFile = File(file.path!);

        bytes = await pdfFile.readAsBytes();

        filename = file.name;
        mimeType = 'application/pdf';
      }

      // ==========================================
      // VALIDATION
      // ==========================================

      if (bytes.isEmpty) {
        throw Exception('Selected file is empty');
      }

      const int maxSize = 20 * 1024 * 1024;

      if (bytes.length > maxSize) {
        throw Exception('File size must be under 20 MB');
      }

      if (!context.mounted) return;

      // ==========================================
      // BASE64
      // ==========================================

      final String dataBase64 = base64Encode(bytes);

      debugPrint('========== INVOICE UPLOAD ==========');
      debugPrint('Type: $invoiceType');
      debugPrint('Filename: $filename');
      debugPrint('MimeType: $mimeType');
      debugPrint('File Size: ${bytes.length}');
      debugPrint('====================================');

      // ==========================================
      // EXTRACT API
      // ==========================================

      final invoiceVM = context.read<InvoiceController>();

      final extractedData = await invoiceVM.extractApi(
        context: context,
        filename: filename,
        mimeType: mimeType,
        dataBase64: dataBase64,
        hintType: invoiceType,
      );

      if (!context.mounted) return;

      if (extractedData == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to extract invoice'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      debugPrint('INVOICE EXTRACT SUCCESS');

      // ==========================================
      // OPEN NEW PURCHASE INVOICE SCREEN
      // ==========================================

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => NewPurchaseInvoiceScreen(
            invoiceType: invoiceType,
            extractedData: extractedData,
          ),
        ),
      );
    } catch (e, stackTrace) {
      debugPrint('========== UPLOAD ERROR ==========');
      debugPrint('ERROR: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Upload failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isUploading = false;
    }
  }
}
