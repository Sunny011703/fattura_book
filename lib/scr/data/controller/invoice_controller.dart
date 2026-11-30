import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fattura_book_new_15_aug/scr/data/model/GetInvoiceDetailModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/company_repository.dart';
import 'package:fattura_book_new_15_aug/scr/screen/InvoicePdfService.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/duplicatesModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/extractModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_customer_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/customer_repository.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/invoice_repository.dart';
import 'package:flutter/material.dart';

class InvoiceController extends ChangeNotifier {
  Future<File> downloadInvoicePdf(
    BuildContext context,
    GetInvoiceDetailModel invoiceModel,
  ) async {
    final repository = CompanyRepository();
    final company = await repository.getCompanyRepo(context);
    if (company?.data == null) {
      throw Exception('Unable to load company details. Please retry.');
    }
    if (!context.mounted) throw Exception('Invoice screen closed');

    Future<Uint8List?> loadImage(String? path) async {
      if (path == null || path.trim().isEmpty) return null;
      if (!context.mounted) return null;
      final encoded = await repository.getFileBase64Repository(
        path.trim(),
        context,
      );
      if (encoded == null || encoded.trim().isEmpty) {
        throw Exception(
          'Unable to load invoice header or signature. Please retry.',
        );
      }
      final bytes = base64Decode(
        encoded.split(',').last.replaceAll(RegExp(r'\s+'), ''),
      );
      if (bytes.isEmpty) throw Exception('Invoice image is empty');
      return bytes;
    }

    final letterhead = await loadImage(company!.data!.letterheadUrl);
    final signature = await loadImage(company.data!.signatureUrl);
    return InvoicePdfService.generateAndDownloadInvoicePdf(
      invoiceModel: invoiceModel,
      company: company.data!,
      letterheadBytes: letterhead,
      signatureBytes: signature,
    );
  }

  bool isLoading = false;

  final myRepo = InvoiceRepository();
  final myRepos = CustomerRepository();

  GetCustomerModel? getCustomer;
  String? selectedCustomer;
  List<dynamic> customers = [];
  bool isCustomerLoading = false;

  // ==========================================
  // EXTRACTED INVOICE VALUES
  // ==========================================

  double? extractedTaxable;
  double? extractedCGST;
  double? extractedSGST;
  double? extractedIGST;
  double? extractedTotal;
  final TextEditingController manualTotalController = TextEditingController();

  bool get hasManualTotal =>
      double.tryParse(manualTotalController.text.trim()) != null &&
      (double.tryParse(manualTotalController.text.trim()) ?? 0) > 0;

  final TextEditingController invoiceNumberController = TextEditingController();

  final TextEditingController invoiceDateController = TextEditingController();

  final TextEditingController dueDateController = TextEditingController();

  final TextEditingController notesController = TextEditingController();

  final List<Map<String, TextEditingController>> lineItems = [];

  InvoiceController() {
    manualTotalController.addListener(refreshCalculations);
    addLineItem(notify: false);
  }

  // ==========================================
  // ADD LINE ITEM
  // ==========================================

  void addLineItem({bool notify = true}) {
    final item = {
      'description': TextEditingController(),
      'hsn': TextEditingController(),
      'qty': TextEditingController(text: '1'),
      'rate': TextEditingController(text: '0'),
      'gst': TextEditingController(text: '18'),
    };

    // Jab bhi Qty, Rate ya GST change ho
    item['qty']!.addListener(refreshCalculations);
    item['rate']!.addListener(refreshCalculations);
    item['gst']!.addListener(refreshCalculations);

    lineItems.add(item);

    if (notify) {
      notifyListeners();
    }
  }

  // ==========================================
  // REMOVE LINE ITEM
  // ==========================================

  void removeLineItem(int index) {
    if (lineItems.length <= 1) return;

    final item = lineItems[index];

    for (final controller in item.values) {
      controller.dispose();
    }

    lineItems.removeAt(index);

    notifyListeners();
  }

  // ==========================================
  // UPDATE CUSTOMER
  // ==========================================

  void updateCustomer(String? value) {
    selectedCustomer = value;
    notifyListeners();
  }

  // ==========================================
  // REFRESH CALCULATIONS
  // ==========================================

  void refreshCalculations() {
    notifyListeners();
  }

  // ==========================================
  // TOTAL TAXABLE
  // ==========================================

  double get totalTaxable {
    double total = 0;

    for (var item in lineItems) {
      double qty = double.tryParse(item['qty']!.text) ?? 0;

      double rate = double.tryParse(item['rate']!.text) ?? 0;

      if (qty > 0 && rate > 0) {
        total += qty * rate;
      }
    }

    // Agar line item se amount calculate nahi hua,
    // to extracted invoice ka taxable amount use hoga.
    if (total == 0 && extractedTaxable != null) {
      return extractedTaxable!;
    }

    return total;
  }

  // ==========================================
  // TOTAL CGST
  // ==========================================

  double get totalCGST {
    double total = 0;

    for (var item in lineItems) {
      double qty = double.tryParse(item['qty']!.text) ?? 0;

      double rate = double.tryParse(item['rate']!.text) ?? 0;

      double gst = double.tryParse(item['gst']!.text) ?? 0;

      if (qty > 0 && rate > 0) {
        double amount = qty * rate;

        total += (amount * (gst / 100)) / 2;
      }
    }

    // Agar line item se CGST calculate nahi hua,
    // to extracted CGST use hoga.
    if (total == 0 && extractedCGST != null) {
      return extractedCGST!;
    }

    return total;
  }

  // ==========================================
  // TOTAL SGST
  // ==========================================

  double get totalSGST {
    double total = 0;

    for (var item in lineItems) {
      double qty = double.tryParse(item['qty']!.text) ?? 0;

      double rate = double.tryParse(item['rate']!.text) ?? 0;

      double gst = double.tryParse(item['gst']!.text) ?? 0;

      if (qty > 0 && rate > 0) {
        double amount = qty * rate;

        total += (amount * (gst / 100)) / 2;
      }
    }

    // Agar line item se SGST calculate nahi hua,
    // to extracted SGST use hoga.
    if (total == 0 && extractedSGST != null) {
      return extractedSGST!;
    }

    return total;
  }

  // ==========================================
  // TOTAL IGST
  // ==========================================

  double get totalIGST {
    return extractedIGST ?? 0;
  }

  // ==========================================
  // GRAND TOTAL
  // ==========================================

  double get grandTotal {
    final manual = double.tryParse(manualTotalController.text.trim());
    if (manual != null && manual > 0) return manual;
    final calculatedTotal = totalTaxable + totalCGST + totalSGST + totalIGST;
    if (calculatedTotal > 0) return calculatedTotal;
    if (extractedTotal != null && extractedTotal! > 0) return extractedTotal!;
    return 0;
  }

  // ==========================================
  // SELECT DATE
  // ==========================================

  Future<void> selectDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      controller.text =
          '${picked.year}-'
          '${picked.month.toString().padLeft(2, '0')}-'
          '${picked.day.toString().padLeft(2, '0')}';

      notifyListeners();
    }
  }

  Future<void> saveInvoice(
    BuildContext context, {
    required String? partyId,
    required String invoiceType,
  }) async {
    if (invoiceNumberController.text.trim().isEmpty) {
      CustomToast.error(context: context, title: 'Invoice Number is required');
      return;
    }

    if (partyId == null || partyId.trim().isEmpty) {
      CustomToast.error(
        context: context,
        title: invoiceType.toLowerCase() == 'sales'
            ? 'Please select a customer'
            : 'Please select a vendor',
      );
      return;
    }

    if (invoiceDateController.text.trim().isEmpty) {
      CustomToast.error(context: context, title: 'Invoice Date is required');
      return;
    }

    if (dueDateController.text.trim().isEmpty) {
      CustomToast.error(context: context, title: 'Due Date is required');
      return;
    }

    if (grandTotal <= 0) {
      CustomToast.error(
        context: context,
        title:
            'Invoice total is zero. Please enter valid amounts before saving.',
      );
      return;
    }

    List<Map<String, dynamic>> itemsList = [];

    for (var item in lineItems) {
      double qty = double.tryParse(item['qty']!.text) ?? 0;

      double rate = double.tryParse(item['rate']!.text) ?? 0;

      double gst = double.tryParse(item['gst']!.text) ?? 0;

      if (qty > 0 && rate > 0) {
        itemsList.add({
          "description": item['description']!.text,
          "hsn_code": item['hsn']!.text,
          "quantity": qty,
          "rate": rate,
          "amount": qty * rate,
          "gst_rate": gst,
        });
      }
    }

    final bool isSales = invoiceType.toLowerCase() == 'sales';

    // Validate duplicates before saving. Never silently allow duplicates.
    if (isLoading) return;
    isLoading = true;
    notifyListeners();
    bool allowDuplicate = false;
    try {
      final duplicateResponse = await myRepo.duplicatesRepository({
        "number": invoiceNumberController.text.trim(),
        "type": isSales ? "sales" : "purchase",
        "party_id": partyId,
        "date": invoiceDateController.text.trim(),
        "total": grandTotal,
      });
      if (!context.mounted) return;
      if (duplicateResponse == null || duplicateResponse['success'] != true) {
        CustomToast.error(
          context: context,
          title: 'Could not check duplicates. Please retry.',
        );
        return;
      }
      final duplicateData = duplicateResponse['data'];
      final exact = duplicateData is Map ? duplicateData['exact'] : null;
      final similar = duplicateData is Map ? duplicateData['similar'] : null;
      final exactCount = exact is List ? exact.length : 0;
      final similarCount = similar is List ? similar.length : 0;
      if (exactCount > 0 || similarCount > 0) {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: const Text('Possible duplicate invoice'),
            content: Text(
              '$exactCount exact and $similarCount similar invoice(s) found. Save another invoice anyway?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Save Anyway'),
              ),
            ],
          ),
        );
        if (!context.mounted || confirmed != true) return;
        allowDuplicate = true;
      }
    } catch (e) {
      debugPrint('DUPLICATE CHECK ERROR => $e');
      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: 'Duplicate check failed. Please retry.',
        );
      }
      return;
    } finally {
      isLoading = false;
      notifyListeners();
    }
    if (!context.mounted) return;

    final data = {
      "number": invoiceNumberController.text.trim(),
      "type": isSales ? "sales" : "purchase",
      "party_kind": isSales ? "customer" : "vendor",
      "party_id": partyId,
      "date": invoiceDateController.text.trim(),
      "due_date": dueDateController.text.trim(),

      "taxable": totalTaxable,
      "cgst": totalCGST,
      "sgst": totalSGST,
      "igst": totalIGST,
      "total": grandTotal,

      "notes": notesController.text.trim(),

      "items": itemsList,

      "allow_duplicate": allowDuplicate,
    };

    debugPrint(
      "CREATE INVOICE: type=${data["type"]}, number=${data["number"]}",
    );

    isLoading = true;
    notifyListeners();

    try {
      dynamic response = await myRepo.createInvoiceRepository(data, context);

      debugPrint("CREATE INVOICE RESPONSE => $response");

      if (response == null) {
        isLoading = false;
        notifyListeners();
        return;
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint("CREATE INVOICE ERROR => $e");

      isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================
  // GET CUSTOMER API
  // ==========================================

  Future<void> getCustomerApi(
    BuildContext context, {
    String? customerId,
  }) async {
    isCustomerLoading = true;
    notifyListeners();

    try {
      final response = await myRepos.getCustomerRepo(context);

      if (response != null) {
        customers = response.data ?? [];
        if (customerId != null) selectedCustomer = customerId;
      }
    } catch (e) {
      debugPrint("CUSTOMER API ERROR => $e");
    }

    isCustomerLoading = false;
    notifyListeners();
  }

  // ==========================================
  // DELETE INVOICE API
  // ==========================================

  Future<void> deleteInvoiceAPi(
    BuildContext context, {
    required String? customerId,
  }) async {
    if (customerId == null || customerId.trim().isEmpty) {
      CustomToast.error(context: context, title: "Customer ID is required");
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final bool isDeleted = await myRepo.deleteInvoiceRepo(
        context,
        customerId: customerId,
      );

      if (isDeleted) {
        // Delete ke baad customer list refresh
        await getCustomerApi(context);
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================
  // EXTRACT API
  // ==========================================

  DuplicatesModel? duplicatesModel;
  extractModel? external;

  Future<extractModel?> extractApi({
    required BuildContext context,
    required String filename,
    required String mimeType,
    required String dataBase64,
    required String hintType,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await myRepo.extractRepository({
        "filename": filename,
        "mime_type": mimeType,
        "data_base64": dataBase64,
        "hint_type": hintType,
      });

      debugPrint("========== EXTRACT RESPONSE ==========");
      debugPrint("$response");
      debugPrint("======================================");

      if (response != null && response['success'] == true) {
        external = extractModel.fromJson(response);

        if (context.mounted) {
          CustomToast.success(
            context: context,
            title:
                response['message']?.toString() ??
                "Invoice extracted successfully",
          );
        }

        return external;
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title:
              response?['message']?.toString() ?? "Unable to extract invoice",
        );
      }

      return null;
    } catch (e, s) {
      debugPrint("========== EXTRACT API ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("=======================================");

      if (context.mounted) {
        CustomToast.error(context: context, title: e.toString());
      }

      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================
  // DUPLICATES API
  // ==========================================

  Future<DuplicatesModel?> duplicatesApi({
    required BuildContext context,
    required String number,
    required String type,
    required String partyId,
    required String date,
    required String total,
    String excludeId = "",
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await myRepo.duplicatesRepository({
        "number": number,
        "type": type,
        "party_id": partyId,
        "date": date,
        "total": double.tryParse(total) ?? 0,
        if (excludeId.isNotEmpty) "exclude_id": excludeId,
      });

      debugPrint("========== DUPLICATES RESPONSE ==========");
      debugPrint("$response");
      debugPrint("=========================================");

      if (response != null && response['success'] == true) {
        duplicatesModel = DuplicatesModel.fromJson(response);

        return duplicatesModel;
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title:
              response?['message']?.toString() ??
              "Unable to check duplicate invoice",
        );
      }

      return null;
    } catch (e, s) {
      debugPrint("========== DUPLICATES API ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("===========================================");

      if (context.mounted) {
        CustomToast.error(context: context, title: e.toString());
      }

      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================
  // SET EXTRACTED INVOICE DATA
  // ==========================================

  void setExtractedInvoiceData(extractModel data) {
    final extracted = data.data?.extracted;

    if (extracted == null) {
      return;
    }

    // ==========================================
    // BASIC INVOICE DATA
    // ==========================================

    invoiceNumberController.text = extracted.number?.toString() ?? '';

    invoiceDateController.text = extracted.date?.toString() ?? '';

    dueDateController.text = extracted.dueDate?.toString() ?? '';

    notesController.text = extracted.notes?.toString() ?? '';

    // ==========================================
    // EXTRACTED AMOUNTS
    // ==========================================

    extractedTaxable = extracted.taxable;

    extractedCGST = extracted.cgst;

    extractedSGST = extracted.sgst;

    extractedIGST = extracted.igst;

    extractedTotal = extracted.total;
    manualTotalController.clear();

    // ==========================================
    // DEBUG EXTRACTED DATA
    // ==========================================

    debugPrint("========== SET EXTRACTED DATA ==========");
    debugPrint("Invoice Number => ${extracted.number}");
    debugPrint("Invoice Date => ${extracted.date}");
    debugPrint("Due Date => ${extracted.dueDate}");
    debugPrint("Taxable => ${extracted.taxable}");
    debugPrint("CGST => ${extracted.cgst}");
    debugPrint("SGST => ${extracted.sgst}");
    debugPrint("IGST => ${extracted.igst}");
    debugPrint("Total => ${extracted.total}");
    debugPrint("Notes => ${extracted.notes}");
    debugPrint("=========================================");

    // ==========================================
    // REMOVE OLD ITEMS
    // ==========================================

    for (final item in lineItems) {
      for (final controller in item.values) {
        controller.dispose();
      }
    }

    lineItems.clear();

    // ==========================================
    // ADD EMPTY ITEM
    // ==========================================

    addLineItem(notify: false);

    // ==========================================
    // MATCHED PARTY
    // ==========================================

    final matchedPartyId = data.data?.matchedPartyId;

    final matchedPartyKind = data.data?.matchedPartyKind?.toLowerCase();

    selectedCustomer = null;
    if (matchedPartyId != null && matchedPartyId.isNotEmpty) {
      // Customer match sirf sales ke customer
      // selection ke liye set hoga.
      if (matchedPartyKind == 'customer') {
        selectedCustomer = matchedPartyId;
      }
    }

    notifyListeners();
  }

  // ==========================================
  // DISPOSE
  // ==========================================

  @override
  void dispose() {
    invoiceNumberController.dispose();
    invoiceDateController.dispose();
    dueDateController.dispose();
    notesController.dispose();
    manualTotalController.dispose();

    for (final item in lineItems) {
      for (final controller in item.values) {
        controller.dispose();
      }
    }

    super.dispose();
  }
}
