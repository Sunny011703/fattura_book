import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_template_model.dart';
import 'package:flutter/material.dart';

class EmailTemplateRepository {
  final BaseDioServices baseDioServices = DioService();

  Future<GetTemplateModel?> getEmailTemplates(BuildContext context) async {
    try {
      debugPrint("========== GET EMAIL TEMPLATES ==========");

      final response = await baseDioServices.get(ApiEndpoints.emailTemplates);

      debugPrint("EMAIL TEMPLATE GET RESPONSE => $response");

      if (response['success'] == true) {
        return GetTemplateModel.fromJson(Map<String, dynamic>.from(response));
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title:
              response['message']?.toString() ??
              'Unable to get email templates',
        );
      }

      return null;
    } catch (e, s) {
      debugPrint("========== GET EMAIL TEMPLATES ERROR ==========");

      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);

      if (context.mounted) {
        CustomToast.error(context: context, title: e.toString());
      }

      return null;
    }
  }

  Future<GetTemplateModel?> createEmailTemplate(
    Map<String, dynamic> data,
    BuildContext context,
  ) async {
    try {
      debugPrint("========== CREATE EMAIL TEMPLATE ==========");

      debugPrint("DATA => $data");

      final response = await baseDioServices.post(
        ApiEndpoints.emailTemplates,
        data,
      );

      debugPrint("EMAIL TEMPLATE POST RESPONSE => $response");

      if (response['success'] == true) {
        if (context.mounted) {
          CustomToast.success(
            context: context,
            title:
                response['message']?.toString() ??
                'Email template created successfully',
          );
        }

        return GetTemplateModel.fromJson(Map<String, dynamic>.from(response));
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title:
              response['message']?.toString() ??
              'Unable to create email template',
        );
      }

      return null;
    } catch (e, s) {
      debugPrint("========== CREATE EMAIL TEMPLATE ERROR ==========");

      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);

      if (context.mounted) {
        CustomToast.error(context: context, title: e.toString());
      }

      return null;
    }
  }
}
