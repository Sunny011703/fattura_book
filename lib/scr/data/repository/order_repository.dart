import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/GetSalesOrdersModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_dispath_orders_model.dart';
import 'package:flutter/material.dart';

class OrderRepository {
  final BaseDioServices baseDioServices = DioService();

  Future<GetSalesOrdersModel?> getSalestRepo(BuildContext context) async {
    try {
      final response = await baseDioServices.get(ApiEndpoints.salesOrder);
      if (response['success'] == true) {
        final customerModel = GetSalesOrdersModel.fromJson(response);
        return customerModel;
      }
      if (!context.mounted) {
        return GetSalesOrdersModel.fromJson(response);
      }
      CustomToast.error(context: context, title: response['message']?.toString() ?? 'Something went wrong');
      return GetSalesOrdersModel.fromJson(response);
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

  Future<GetDispathOrdersModel?> getDispathOrderRepo(BuildContext context) async {
    try {
      final response = await baseDioServices.get(ApiEndpoints.dispatchOrders);
      if (response['success'] == true) {
        final dispatchOrderModel = GetDispathOrdersModel.fromJson(response);
        return dispatchOrderModel;
      }

      if (!context.mounted) {
        return GetDispathOrdersModel.fromJson(response);
      }
      CustomToast.error(
        context: context,
        title: response['message']?.toString() ?? 'Something went wrong',
      );

      return GetDispathOrdersModel.fromJson(response);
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



}