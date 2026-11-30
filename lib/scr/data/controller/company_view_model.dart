import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/company_deatils_molde.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/company_repository.dart';
import 'package:flutter/material.dart';

class CompanyViewModel extends ChangeNotifier {
  final CompanyRepository myRepo = CompanyRepository();

  bool isLoading = false;

  GetCompanyDeatilsMolde? companyDetails;

  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController legalNameController = TextEditingController();
  final TextEditingController proprietorNameController =
      TextEditingController();
  final TextEditingController businessConstitutionController =
      TextEditingController();
  final TextEditingController panController = TextEditingController();
  final TextEditingController gstinController = TextEditingController();
  final TextEditingController companyAddressController =
      TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController stateCodeController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final TextEditingController companyPhoneController = TextEditingController();
  final TextEditingController companyEmailController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();
  final TextEditingController paymentLinkController = TextEditingController();
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController bankHolderNameController =
      TextEditingController();
  final TextEditingController branchNameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ifscController = TextEditingController();
  final TextEditingController upiIdController = TextEditingController();
  final TextEditingController authorisedController = TextEditingController();
  final TextEditingController designationController = TextEditingController();
  final TextEditingController senderNameController = TextEditingController();
  final TextEditingController fromAddressController = TextEditingController();

  bool gstRegistered = false;
  bool printBankDetails = false;
  bool msmeRegistered = false;
  String? letterheadPath;
  String? signaturePath;
  Uint8List? letterheadBytes;
  Uint8List? signatureBytes;

  Future<void> getCompanyApi(
    BuildContext context, {
    bool loadImages = false,
  }) async {
    if (isLoading) {
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final response = await myRepo.getCompanyRepo(context);

      if (response != null) {
        companyDetails = response;
        setCompanyData();
        if (loadImages && context.mounted) {
          await loadCompanyImages(context);
        }
      }
    } catch (e, s) {
      debugPrint("========== COMPANY VIEW MODEL ERROR ==========");

      debugPrint("ERROR => $e");

      debugPrintStack(stackTrace: s);

      debugPrint("==============================================");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void setCompanyData() {
    final data = companyDetails?.data;

    if (data == null) {
      return;
    }

    businessNameController.text = data.companyName?.toString() ?? "";
    legalNameController.text = data.legalName?.toString() ?? "";
    proprietorNameController.text = data.proprietorName?.toString() ?? "";
    businessConstitutionController.text =
        data.businessConstitution?.toString() ?? "";
    panController.text = data.pan?.toString() ?? "";
    gstinController.text = data.gstin?.toString() ?? "";
    companyAddressController.text = data.companyAddress?.toString() ?? "";
    cityController.text = data.city?.toString() ?? "";
    stateController.text = data.state?.toString() ?? "";
    stateCodeController.text = data.stateCode?.toString() ?? "";
    pinCodeController.text = data.pinCode?.toString() ?? "";
    companyPhoneController.text = data.companyPhone?.toString() ?? "";
    companyEmailController.text = data.companyEmail?.toString() ?? "";
    websiteController.text = data.website?.toString() ?? "";
    paymentLinkController.text = data.paymentLink?.toString() ?? "";
    gstRegistered = data.gstRegistered ?? false;
    letterheadPath = data.letterheadUrl?.toString();
    signaturePath = data.signatureUrl?.toString();

    bankHolderNameController.text = data.bankAccountHolder?.toString() ?? "";
    bankNameController.text = data.bankName?.toString() ?? "";
    branchNameController.text = data.bankBranch?.toString() ?? "";
    accountNumberController.text = data.bankAccountNumber?.toString() ?? "";
    ifscController.text = data.bankIfsc?.toString() ?? "";
    upiIdController.text = data.bankIfsc?.toString() ?? "";
    printBankDetails = data.printBankDetails ?? false;
    designationController.text =
        data.authorisedSignatoryDesignation?.toString() ?? "";
    authorisedController.text = data.authorisedSignatoryName?.toString() ?? "";
    senderNameController.text = data.fromEmail?.toString() ?? "";
    fromAddressController.text = data.fromName?.toString() ?? "";
  }

  void setGstRegistered(bool value) {
    gstRegistered = value;
    notifyListeners();
  }

  Future<bool> companyInvoice(BuildContext context) async {
    if (isLoading) {
      return false;
    }

    isLoading = true;
    notifyListeners();

    try {
      final Map<String, dynamic> data = {
        "business_constitution": businessConstitutionController.text.trim(),
        "city": cityController.text.trim(),
        "company_address": companyAddressController.text.trim(),
        "company_email": companyEmailController.text.trim(),
        "company_name": businessNameController.text.trim(),
        "company_phone": companyPhoneController.text.trim(),
        "gst_registered": gstRegistered,
        "gstin": gstinController.text.trim(),
        "legal_name": legalNameController.text.trim(),
        "pan": panController.text.trim(),
        "payment_link": paymentLinkController.text.trim(),
        "pin_code": pinCodeController.text.trim(),
        "proprietor_name": proprietorNameController.text.trim(),
        "state": stateController.text.trim(),
        "state_code": stateCodeController.text.trim(),
        "website": websiteController.text.trim(),
        "letterhead_url": letterheadPath,
        "signature_url": signaturePath,
      };
      debugPrint("========== COMPANY UPDATE ==========");
      debugPrint("DATA => $data");
      debugPrint("====================================");
      final response = await myRepo.createCompanyRepository(data, context);
      debugPrint("COMPANY UPDATE RESPONSE => $response");
      return response != null;
    } catch (e, s) {
      debugPrint("========== COMPANY UPDATE ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("===========================================");

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> bankDetailsApi(BuildContext context) async {
    if (isLoading) {
      return false;
    }

    isLoading = true;
    notifyListeners();

    try {
      final Map<String, dynamic> data = {
        "bank_account_holder": bankHolderNameController.text.trim(),
        "bank_account_number": accountNumberController.text.trim(),
        "bank_branch": branchNameController.text.trim(),
        "bank_ifsc": ifscController.text.trim(),
        "bank_name": bankNameController.text.trim(),
        "upi_id": upiIdController.text.trim(),
        "print_bank_details": printBankDetails,
      };
      debugPrint("========== COMPANY UPDATE ==========");
      debugPrint("DATA => $data");
      debugPrint("====================================");
      final response = await myRepo.createCompanyRepository(data, context);
      debugPrint("COMPANY UPDATE RESPONSE => $response");
      return response != null;
    } catch (e, s) {
      debugPrint("========== COMPANY UPDATE ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("===========================================");

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> authorisedSignatoryApi(BuildContext context) async {
    if (isLoading) {
      return false;
    }

    isLoading = true;
    notifyListeners();

    try {
      final Map<String, dynamic> data = {
        "authorised_signatory_designation": authorisedController.text.trim(),
        "authorised_signatory_name": designationController.text.trim(),
        "msme_number": "",
        "msme_registered": msmeRegistered,
      };
      debugPrint("========== COMPANY UPDATE ==========");
      debugPrint("DATA => $data");
      debugPrint("====================================");
      final response = await myRepo.createCompanyRepository(data, context);
      debugPrint("COMPANY UPDATE RESPONSE => $response");
      return response != null;
    } catch (e, s) {
      debugPrint("========== COMPANY UPDATE ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("===========================================");

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> senderEmailApi(BuildContext context) async {
    if (isLoading) {
      return false;
    }

    isLoading = true;
    notifyListeners();

    try {
      final String senderName = senderNameController.text.trim();

      final String fromAddress = fromAddressController.text.trim();

      if (senderName.isEmpty) {
        debugPrint("SENDER NAME EMPTY");

        if (context.mounted) {
          CustomToast.error(
            context: context,
            title: "Please enter sender name",
          );
        }

        return false;
      }

      if (fromAddress.isEmpty) {
        debugPrint("FROM ADDRESS EMPTY");

        if (context.mounted) {
          CustomToast.error(
            context: context,
            title: "Please enter from email address",
          );
        }

        return false;
      }

      // Basic email validation
      final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

      if (!emailRegex.hasMatch(fromAddress)) {
        debugPrint("INVALID EMAIL => $fromAddress");

        if (context.mounted) {
          CustomToast.error(
            context: context,
            title: "Please enter a valid email address",
          );
        }

        return false;
      }

      final Map<String, dynamic> data = {
        "from_email": fromAddress,
        "from_name": senderName,
      };

      debugPrint("========== COMPANY EMAIL UPDATE ==========");

      debugPrint("SENDER NAME => $senderName");
      debugPrint("FROM EMAIL => $fromAddress");
      debugPrint("DATA => $data");

      debugPrint("===========================================");

      // ==========================================================
      // COMPANY PUT API
      // ==========================================================

      final response = await myRepo.createCompanyRepository(data, context);

      debugPrint("COMPANY UPDATE RESPONSE => $response");

      if (response == null) {
        debugPrint("COMPANY EMAIL UPDATE FAILED");
        return false;
      }

      debugPrint("========== COMPANY EMAIL UPDATE SUCCESS ==========");

      return true;
    } catch (e, s) {
      debugPrint("========== COMPANY UPDATE ERROR ==========");

      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");

      debugPrintStack(stackTrace: s);

      debugPrint("===========================================");

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> uploadAndSaveImage(
    BuildContext context, {
    required File image,
    required bool isLetterhead,
  }) async {
    if (isLoading) return false;
    isLoading = true;
    notifyListeners();
    try {
      final bytes = await image.readAsBytes();
      if (!context.mounted) return false;
      final uploadedPath = await myRepo.uploadImageRepository(image, context);
      if (uploadedPath == null || uploadedPath.isEmpty || !context.mounted) {
        return false;
      }
      // Update only this image so replacing it cannot clear the other one.
      final response = await myRepo.createCompanyRepository({
        isLetterhead ? 'letterhead_url' : 'signature_url': uploadedPath,
      }, context);
      if (response == null) return false;
      if (isLetterhead) {
        letterheadPath = uploadedPath;
        letterheadBytes = bytes;
        companyDetails?.data?.letterheadUrl = uploadedPath;
      } else {
        signaturePath = uploadedPath;
        signatureBytes = bytes;
        companyDetails?.data?.signatureUrl = uploadedPath;
      }
      return true;
    } catch (e) {
      debugPrint('IMAGE SAVE ERROR => $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> removeCompanyImage(
    BuildContext context, {
    required bool isLetterhead,
  }) async {
    if (isLoading) return false;
    isLoading = true;
    notifyListeners();
    try {
      final response = await myRepo.createCompanyRepository({
        isLetterhead ? 'letterhead_url' : 'signature_url': null,
      }, context);
      if (response == null) return false;
      if (isLetterhead) {
        letterheadPath = null;
        letterheadBytes = null;
        companyDetails?.data?.letterheadUrl = null;
      } else {
        signaturePath = null;
        signatureBytes = null;
        companyDetails?.data?.signatureUrl = null;
      }
      return true;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> letterheadApi(
    BuildContext context, {
    required String? letterHeadImg,
    required String? signatureImg,
  }) async {
    if (isLoading) {
      return false;
    }

    isLoading = true;
    notifyListeners();

    try {
      final Map<String, dynamic> data = {
        "letterhead_url": letterHeadImg,

        "signature_url": signatureImg,
      };

      debugPrint("========== LETTERHEAD UPDATE ==========");

      debugPrint("DATA => $data");

      final response = await myRepo.createCompanyRepository(data, context);

      debugPrint("LETTERHEAD RESPONSE => $response");

      if (response == null) {
        return false;
      }

      letterheadPath = letterHeadImg;

      signaturePath = signatureImg;

      return true;
    } catch (e, s) {
      debugPrint("========== LETTERHEAD ERROR ==========");

      debugPrint("ERROR => $e");

      debugPrintStack(stackTrace: s);

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<Uint8List?> getImageFromPath(String path, BuildContext context) async {
    try {
      if (path.trim().isEmpty) {
        debugPrint("IMAGE PATH EMPTY");
        return null;
      }

      debugPrint("========== GET IMAGE ==========");
      debugPrint("PATH => $path");

      final uri = Uri.tryParse(path.trim());
      if (uri != null && (uri.scheme == 'https' || uri.scheme == 'http')) {
        try {
          // Public image URLs must not receive the app's authorization header.
          final response = await Dio().get<List<int>>(
            uri.toString(),
            options: Options(responseType: ResponseType.bytes),
          );
          if (response.data?.isNotEmpty == true) {
            return Uint8List.fromList(response.data!);
          }
        } catch (e) {
          debugPrint('IMAGE URL LOAD ERROR => $e');
        }
      }
      if (!context.mounted) return null;
      final String? base64String = await myRepo.getFileBase64Repository(
        path.trim(),
        context,
      );

      if (base64String == null || base64String.trim().isEmpty) {
        debugPrint("BASE64 RESPONSE EMPTY");
        return null;
      }

      String cleanBase64 = base64String.trim();

      debugPrint("BASE64 LENGTH => ${cleanBase64.length}");

      // Agar response:
      // data:image/png;base64,xxxxx
      // format me hai
      if (cleanBase64.contains(',')) {
        cleanBase64 = cleanBase64.split(',').last;
      }

      // Extra spaces / new lines remove
      cleanBase64 = cleanBase64
          .replaceAll('\n', '')
          .replaceAll('\r', '')
          .replaceAll(' ', '')
          .trim();

      if (cleanBase64.isEmpty) {
        debugPrint("CLEAN BASE64 EMPTY");
        return null;
      }

      final Uint8List bytes = base64Decode(cleanBase64);

      debugPrint("IMAGE BYTES LENGTH => ${bytes.length}");

      if (bytes.isEmpty) {
        debugPrint("IMAGE BYTES EMPTY");
        return null;
      }

      debugPrint("========== IMAGE DECODE SUCCESS ==========");

      return bytes;
    } catch (e, s) {
      debugPrint("========== IMAGE BASE64 ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("=========================================");

      return null;
    }
  }

  Future<void> loadCompanyImages(BuildContext context) async {
    final headerPath = letterheadPath;
    final signPath = signaturePath;
    final header = headerPath == null || headerPath.trim().isEmpty
        ? null
        : await getImageFromPath(headerPath, context);
    if (!context.mounted) return;
    final sign = signPath == null || signPath.trim().isEmpty
        ? null
        : await getImageFromPath(signPath, context);
    if (letterheadPath == headerPath) letterheadBytes = header;
    if (signaturePath == signPath) signatureBytes = sign;
    notifyListeners();
  }

  void clearCompanyData() {
    businessNameController.clear();
    legalNameController.clear();
    proprietorNameController.clear();
    businessConstitutionController.clear();
    panController.clear();
    gstinController.clear();
    companyAddressController.clear();
    cityController.clear();
    stateController.clear();
    stateCodeController.clear();
    pinCodeController.clear();
    companyPhoneController.clear();
    companyEmailController.clear();
    websiteController.clear();
    paymentLinkController.clear();

    gstRegistered = false;

    letterheadPath = null;
    signaturePath = null;

    letterheadBytes = null;
    signatureBytes = null;

    notifyListeners();
  }

  @override
  void dispose() {
    businessNameController.dispose();
    legalNameController.dispose();
    proprietorNameController.dispose();
    businessConstitutionController.dispose();
    panController.dispose();
    gstinController.dispose();
    companyAddressController.dispose();
    cityController.dispose();
    stateController.dispose();
    stateCodeController.dispose();
    pinCodeController.dispose();
    companyPhoneController.dispose();
    companyEmailController.dispose();
    websiteController.dispose();
    paymentLinkController.dispose();

    super.dispose();
  }
}
