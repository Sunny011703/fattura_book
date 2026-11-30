import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiEndpoints {
  static String get baseUrl => dotenv.env['BASE_URL']!;
  static final String endPoint = "$baseUrl/api/v1/";

  static final String register = "${endPoint}auth/register";
  static final String login = "${endPoint}auth/login";
  static final String forgotPassword = "${endPoint}auth/forgot-password/request-otp";
  static final String resetPassword = "${endPoint}auth/forgot-password/reset";
  static final String customers = "${endPoint}customers";
  static final String vendors = "${endPoint}vendors";
  static final String homeReports = "${endPoint}reports";
  static final String invoices = "${endPoint}invoices";
  static final String payments = "${endPoint}payments";
  static final String salesOrder = "${endPoint}sales-orders";
  static final String dispatchOrders = "${endPoint}dispatch-orders";
  static final String whatAppMassage = "${endPoint}whatsapp/messages";
  static final String company = "${endPoint}settings/company";
  static const String files = "/api/v1/files";
  static const String emailTemplates = "/api/v1/email-templates";
  static const String extract = "/api/v1/invoices/extract";
  static const String duplicates = "/api/v1/invoices/check-duplicates";
}
