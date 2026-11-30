import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/company_deatils_molde.dart';
import 'package:flutter/material.dart';

class CompanyRepository {
  final BaseDioServices baseDioServices;

  CompanyRepository({BaseDioServices? services})
    : baseDioServices = services ?? DioService();

  // ============================================================
  // GET COMPANY
  // ============================================================

  Future<GetCompanyDeatilsMolde?> getCompanyRepo(BuildContext context) async {
    try {
      final response = await baseDioServices.get(ApiEndpoints.company);

      debugPrint("========== GET COMPANY RESPONSE ==========");
      debugPrint("RESPONSE => $response");
      debugPrint("==========================================");

      if (response['success'] == true) {
        return GetCompanyDeatilsMolde.fromJson(response);
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: response['message']?.toString() ?? 'Something went wrong',
        );
      }

      return null;
    } catch (e, s) {
      debugPrint("========== GET COMPANY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("========================================");

      if (context.mounted) {
        CustomToast.error(context: context, title: e.toString());
      }

      return null;
    }
  }

  // ============================================================
  // UPDATE COMPANY
  // ============================================================

  Future<dynamic> createCompanyRepository(
    Map<String, dynamic> data,
    BuildContext context,
  ) async {
    try {
      debugPrint("========== UPDATE COMPANY REQUEST ==========");
      debugPrint("URL => ${ApiEndpoints.company}");
      debugPrint("METHOD => PUT");
      debugPrint("DATA => $data");
      debugPrint("=============================================");

      final response = await baseDioServices.put(ApiEndpoints.company, data);

      debugPrint("========== UPDATE COMPANY RESPONSE ==========");
      debugPrint("RESPONSE => $response");
      debugPrint("==============================================");

      if (response['success'] == true) {
        if (context.mounted) {
          CustomToast.success(
            context: context,
            title:
                response['message']?.toString() ?? 'Company saved successfully',
          );
        }

        return response;
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: response['message']?.toString() ?? 'Unable to save company',
        );
      }

      return null;
    } catch (e, s) {
      debugPrint("========== UPDATE COMPANY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("==========================================");

      if (context.mounted) {
        CustomToast.error(context: context, title: e.toString());
      }

      return null;
    }
  }

  // ============================================================
  // UPLOAD IMAGE
  // ============================================================

  Future<String?> uploadImageRepository(File file, BuildContext context) async {
    try {
      debugPrint("========== IMAGE UPLOAD REQUEST ==========");
      debugPrint("FILE PATH => ${file.path}");
      debugPrint("FILE NAME => ${file.path.split('/').last}");
      debugPrint("===========================================");

      final formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(
          file.path,
          filename: file.path.split('/').last,
        ),
      });

      final response = await baseDioServices.post(ApiEndpoints.files, formData);

      debugPrint("========== IMAGE UPLOAD RESPONSE ==========");
      debugPrint("RESPONSE => $response");
      debugPrint("============================================");

      if (response['success'] == true) {
        final data = response['data'];

        // Case 1:
        // {
        //   "data": {
        //     "path": "abc/letterhead/image.png"
        //   }
        // }
        if (data is Map<String, dynamic>) {
          final path = data['path']?.toString();

          if (path != null && path.isNotEmpty) {
            return path;
          }

          // Agar backend "url" naam se bheje
          final url = data['url']?.toString();

          if (url != null && url.isNotEmpty) {
            return url;
          }
        }

        // Case 2:
        // {
        //   "data": "abc/letterhead/image.png"
        // }
        if (data is String && data.isNotEmpty) {
          return data;
        }
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: response['message']?.toString() ?? 'Image upload failed',
        );
      }

      return null;
    } catch (e, s) {
      debugPrint("========== IMAGE UPLOAD ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("=========================================");

      if (context.mounted) {
        CustomToast.error(context: context, title: e.toString());
      }

      return null;
    }
  }

  Future<String?> getFileBase64Repository(
    String path,
    BuildContext context,
  ) async {
    try {
      debugPrint("========== GET FILE ==========");
      debugPrint("PATH => $path");

      final response = await baseDioServices.get(
        ApiEndpoints.files,
        queryParameters: {"path": path, "format": "base64"},
      );

      debugPrint('FILE API SUCCESS => ${response['success']}');

      if (response['success'] == true) {
        final data = response['data'];

        if (data is String && data.isNotEmpty) {
          return data;
        }

        if (data is Map<String, dynamic>) {
          final base64Data = (data['data_base64'] ?? data['base64'])
              ?.toString();

          if (base64Data != null && base64Data.isNotEmpty) {
            return base64Data;
          }
        }
      }

      return null;
    } catch (e, s) {
      debugPrint("========== GET FILE BASE64 ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);

      return null;
    }
  }
}
