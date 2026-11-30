import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_consumer_detailsModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_customer_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_reports_model.dart';
import 'package:flutter/material.dart';

class CustomerRepository {
  final BaseDioServices baseDioServices = DioService();

  Future<dynamic> customerRepository(dynamic data, BuildContext context) async {
    try {
      final response = await baseDioServices.post(ApiEndpoints.customers, data);
      if (response['success'] == true) {
        if (!context.mounted) return response;
        CustomToast.success(context: context, title: response['message']?.toString() ?? 'Account created');
        await Future.delayed(const Duration(milliseconds: 500));
        if (!context.mounted) return response;
        Navigator.pop(context);
        // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
        return response;
      }

      if (!context.mounted) return response;
      CustomToast.error(context: context, title: response['message']?.toString() ?? 'Something went wrong');

      return response;
    } catch (e, s) {
      debugPrint("========== REPOSITORY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint("======================================");
      if (!context.mounted) return null;
      CustomToast.error(context: context, title: e.toString());
      return null;
    }
  }

  Future<GetCustomerModel?> getCustomerRepo(BuildContext context) async {
    try {

      final response = await baseDioServices.get(ApiEndpoints.customers);

      if (response['success'] == true) {
        return GetCustomerModel.fromJson(response);
      }

      if (!context.mounted) {
        return GetCustomerModel.fromJson(response);
      }

      CustomToast.error(context: context, title: response['message']?.toString() ??'Something went wrong',
      );

      return GetCustomerModel.fromJson(response);
    } catch (e, s) {
      debugPrint("========== REPOSITORY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("======================================");

      if (!context.mounted) {
        return null;
      }
      CustomToast.error(context: context, title: e.toString());
      return null;
    }
  }

  Future<GetConsumerDetailsModel?> getCustomerDetailsRepo(BuildContext context, {required String? customerId}) async {
    try {
      final String endpoint;

      if (customerId != null && customerId.trim().isNotEmpty) {
        endpoint = "${ApiEndpoints.customers}?id=${customerId.trim()}";
      } else {
        endpoint = ApiEndpoints.customers;
      }

      final response = await baseDioServices.get(endpoint);

      if (response['success'] == true) {
        return GetConsumerDetailsModel.fromJson(response);
      }

      if (!context.mounted) {
        return GetConsumerDetailsModel.fromJson(response);
      }

      CustomToast.error(context: context, title: response['message']?.toString() ??'Something went wrong',
      );

      return GetConsumerDetailsModel.fromJson(response);
    } catch (e, s) {
      debugPrint("========== REPOSITORY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("======================================");

      if (!context.mounted) {
        return null;
      }
      CustomToast.error(context: context, title: e.toString());
      return null;
    }
  }


  Future<GetReportsModel?> getHomeReportRepo(BuildContext context,{required String?partyId}) async {
    try {

      final response = await baseDioServices.get("${ApiEndpoints.homeReports}?party_kind=customer&party_id=${partyId?.trim()}");
      if (response['success'] == true) {
        // context.read<HomeController>().getInvoicesAPi(context);
        final customerModel = GetReportsModel.fromJson(response);
        return customerModel;

      }
      if (!context.mounted) {
        return GetReportsModel.fromJson(response);
      }
      CustomToast.error(context: context, title: response['message']?.toString() ?? 'Something went wrong');

      return GetReportsModel.fromJson(response);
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


  Future<bool> deleteCustomerRepo(BuildContext context, {required String? customerId}) async {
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
        "${ApiEndpoints.customers}?id=${Uri.encodeComponent(customerId.trim())}",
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