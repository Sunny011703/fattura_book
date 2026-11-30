import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_payment_model.dart';
import 'package:flutter/material.dart';

class PayMentRepository {
  final BaseDioServices baseDioServices = DioService();
  Future<GetPaymentModel?> getPaymentRepo(BuildContext context) async {
    try {

      final response = await baseDioServices.get(ApiEndpoints.payments);
      if (response['success'] == true) {
        final customerModel = GetPaymentModel.fromJson(response);
        return customerModel;
      }
      if (!context.mounted) {
        return GetPaymentModel.fromJson(response);
      }
      CustomToast.error(context: context, title: response['message']?.toString() ?? 'Something went wrong');

      return GetPaymentModel.fromJson(response);
    } catch (e, s) {
      debugPrint("========== REPOSITORY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("======================================");

      if (!context.mounted) {return null;}

      CustomToast.error(context: context, title: e.toString());

      return null;
    }
  }


  Future<dynamic> paymentRepository(
      dynamic data,
      BuildContext context,
      ) async {
    try {
      final response = await baseDioServices.post(
        ApiEndpoints.payments,
        data,
      );

      if (response['success'] == true) {
        if (!context.mounted) return response;

        CustomToast.success(
          context: context,
          title: response['message']?.toString() ?? 'Payment created successfully',
        );

        await Future.delayed(
          const Duration(milliseconds: 500),
        );

        if (!context.mounted) return response;

        Navigator.pop(context);

        return response;
      }

      if (!context.mounted) return response;

      CustomToast.error(
        context: context,
        title: response['message']?.toString() ?? 'Something went wrong',
      );

      return response;
    } catch (e, s) {
      debugPrint("========== REPOSITORY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("======================================");

      if (!context.mounted) return null;

      CustomToast.error(
        context: context,
        title: e.toString(),
      );

      return null;
    }
  }

  Future<bool> deletePaymentRepo(BuildContext context, {required String? customerId}) async {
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
        "${ApiEndpoints.payments}?id=${Uri.encodeComponent(customerId.trim())}",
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


}