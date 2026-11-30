import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/getWhatAppMassageModel.dart';
import 'package:flutter/material.dart';

class WhatAppMassageRepository {
  final BaseDioServices baseDioServices = DioService();

  Future<GetWhatAppMassageModel?> getWhatAppMassageRepo(BuildContext context) async {
    try {

      final response = await baseDioServices.get(ApiEndpoints.whatAppMassage);
      if (response['success'] == true) {
        final customerModel = GetWhatAppMassageModel.fromJson(response);
        return customerModel;
      }
      if (!context.mounted) {
        return GetWhatAppMassageModel.fromJson(response);
      }
      CustomToast.error(context: context, title: response['message']?.toString() ?? 'Something went wrong');

      return GetWhatAppMassageModel.fromJson(response);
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


}