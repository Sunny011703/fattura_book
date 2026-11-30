import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/GetInvoiceDetailModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_home_report_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_recent_invoice_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeRepository {
  final BaseDioServices baseDioServices = DioService();

  Future<GetHomeReportModel?> getHomeReportRepo(BuildContext context) async {
    try {

      final response = await baseDioServices.get(ApiEndpoints.homeReports);
      if (response['success'] == true) {
        context.read<HomeController>().getInvoicesAPi(context);
        final customerModel = GetHomeReportModel.fromJson(response);
        return customerModel;

      }
      if (!context.mounted) {
        return GetHomeReportModel.fromJson(response);
      }
      CustomToast.error(context: context, title: response['message']?.toString() ?? 'Something went wrong');

      return GetHomeReportModel.fromJson(response);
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


  Future<GetRecentInvoiceModel?> getInvoices(BuildContext context) async {
    try {

      final response = await baseDioServices.get(ApiEndpoints.invoices);
      if (response['success'] == true) {
        final customerModel = GetRecentInvoiceModel.fromJson(response);
        return customerModel;
      }
      if (!context.mounted) {
        return GetRecentInvoiceModel.fromJson(response);
      }
      CustomToast.error(context: context, title: response['message']?.toString() ?? 'Something went wrong');

      return GetRecentInvoiceModel.fromJson(response);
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

  Future<GetInvoiceDetailModel?> getInvoiceDetail(
      BuildContext context, {
        required String invoiceId,
      }) async {
    try {
      final response = await baseDioServices.get(
        "${ApiEndpoints.invoices}?id=$invoiceId",
      );

      if (response['success'] == true) {
        return GetInvoiceDetailModel.fromJson(response);
      }

      if (!context.mounted) {
        return GetInvoiceDetailModel.fromJson(response);
      }

      CustomToast.error(
        context: context,
        title: response['message']?.toString() ??
            'Something went wrong',
      );

      return GetInvoiceDetailModel.fromJson(response);
    } catch (e, s) {
      debugPrint(
        "========== INVOICE DETAIL ERROR ==========",
      );
      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
      debugPrint(
        "==========================================",
      );

      if (!context.mounted) {
        return null;
      }

      CustomToast.error(
        context: context,
        title: e.toString(),
      );

      return null;
    }
  }


}