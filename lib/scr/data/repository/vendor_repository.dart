import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_reports_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_vendor_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/vendro_detail_model.dart';
import 'package:flutter/material.dart';

class VendorRepository {
  final BaseDioServices baseDioServices = DioService();


  Future<GetVendorModel?> getCustomerRepo(BuildContext context) async {
    try {

      final response = await baseDioServices.get(ApiEndpoints.vendors);
      if (response['success'] == true) {
        final customerModel = GetVendorModel.fromJson(response);
        return customerModel;
      }
      if (!context.mounted) {
        return GetVendorModel.fromJson(response);
      }
      CustomToast.error(context: context, title: response['message']?.toString() ?? 'Something went wrong');

      return GetVendorModel.fromJson(response);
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

  Future<GetVendorDetailsModel?> getVendorDetailsRepo(BuildContext context, {required String? vendorsId}) async {
    try {
      final String endpoint;

      if (vendorsId != null && vendorsId.trim().isNotEmpty) {
        endpoint = "${ApiEndpoints.vendors}?id=${vendorsId.trim()}";
      } else {
        endpoint = ApiEndpoints.customers;
      }

      final response = await baseDioServices.get(endpoint);

      if (response['success'] == true) {
        return GetVendorDetailsModel.fromJson(response);
      }

      if (!context.mounted) {
        return GetVendorDetailsModel.fromJson(response);
      }

      CustomToast.error(context: context, title: response['message']?.toString() ??'Something went wrong',
      );

      return GetVendorDetailsModel.fromJson(response);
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

      final response = await baseDioServices.get("${ApiEndpoints.homeReports}?party_kind=vendor&party_id=${partyId?.trim()}");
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


  Future<dynamic> vendorRepository(dynamic data, BuildContext context) async {
    try {
      final response = await baseDioServices.post(ApiEndpoints.vendors, data);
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

  Future<bool> deleteVendorRepo(BuildContext context, {required String? customerId}) async {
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
        "${ApiEndpoints.vendors}?id=${Uri.encodeComponent(customerId.trim())}",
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