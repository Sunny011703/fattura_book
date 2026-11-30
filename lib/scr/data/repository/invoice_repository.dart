import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:flutter/material.dart';

class InvoiceRepository {

  final BaseDioServices baseDioServices = DioService();

  Future<dynamic> createInvoiceRepository(
      dynamic data,
      BuildContext context,
      ) async {
    try {
      final response = await baseDioServices.post(
        ApiEndpoints.invoices,
        data,
      );

      if (response is Map && response['success'] == true) {
        if (context.mounted) {
          CustomToast.success(
            context: context,
            title: response['message']?.toString() ??
                'Invoice created successfully',
          );

          await Future.delayed(
            const Duration(milliseconds: 500),
          );

          if (context.mounted) {
            Navigator.of(context).pop();
          }
        }

        return response;
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: response is Map
              ? response['message']?.toString() ??
              'Unable to create invoice'
              : 'Unable to create invoice',
        );
      }

      return response;
    } catch (e, stackTrace) {
      debugPrint('========== CREATE INVOICE ERROR ==========');
      debugPrint('Error: $e');
      debugPrintStack(stackTrace: stackTrace);
      debugPrint('==========================================');

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: e.toString(),
        );
      }

      return null;
    }
  }



  Future<bool> deleteInvoiceRepo(BuildContext context, {required String? customerId}) async {
    try {
      if (customerId == null || customerId.trim().isEmpty) {
        if (context.mounted) {
          CustomToast.error(
            context: context,
            title: "Customer ID is required",
          );
        }
        return false;
      }

      final response = await baseDioServices.delete(
        "${ApiEndpoints.invoices}?id=${Uri.encodeComponent(customerId.trim())}",
      );

      if (response['success'] == true) {
        if (context.mounted) {
          CustomToast.success(
            context: context,
            title: response['message']?.toString() ??
                "Customer deleted successfully",
          );
        }

        return true;
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: response['message']?.toString() ??
              "Unable to delete customer",
        );
      }

      return false;
    } catch (e, s) {
      debugPrint("========== DELETE CUSTOMER ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("===========================================");

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: e.toString(),
        );
      }

      return false;
    }
  }

  Future<dynamic> extractRepository(dynamic data) async {
    try {
      final response = await baseDioServices.post(ApiEndpoints.extract, data);

      return response;
    } catch (e, s) {
      debugPrint("========== EXTRACT REPOSITORY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("===============================================");

      rethrow;
    }
  }

  Future<dynamic> duplicatesRepository(dynamic data) async {
    try {
      final response = await baseDioServices.post(
        ApiEndpoints.duplicates,
        data,
      );

      return response;
    } catch (e, s) {
      debugPrint("========== DUPLICATES REPOSITORY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("==================================================");

      rethrow;
    }
  }
}