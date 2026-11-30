import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/dio_service.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/shared_preferences.dart';
import 'package:fattura_book_new_15_aug/scr/screen/app_bottom_nav_bar.dart';
import 'package:fattura_book_new_15_aug/scr/screen/home_screen.dart';
import 'package:flutter/material.dart';

class AuthRepository {
  final BaseDioServices baseDioServices = DioService();

  Future<dynamic> authRepository(dynamic data, BuildContext context) async {
    try {
      final response = await baseDioServices.post(ApiEndpoints.register, data);
      if (response['success'] == true) {
        if (!context.mounted) return response;
        CustomToast.success(
          context: context,
          title: response['message']?.toString() ?? 'Account created',
        );
        await Future.delayed(const Duration(milliseconds: 500));
        if (!context.mounted) return response;
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(builder: (_) => const HomeScreen()),
        // );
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
      CustomToast.error(context: context, title: e.toString());
      return null;
    }
  }

  Future<dynamic> loginRepo(dynamic data, BuildContext context) async {
    try {
      final response = await baseDioServices.post(ApiEndpoints.login, data);

      if (response['success'] == true) {
        final token = response['data']?['token'];
        final userId = response['data']?['user']?['id'];
        if (token != null) {
          await SharedPreferencesHelper.setToken(token.toString());
        }

        if (userId != null) {
          await SharedPreferencesHelper.setUserId(userId.toString());
        }
        debugPrint("💾 SAVED TOKEN => ${SharedPreferencesHelper.getToken()}");
        debugPrint("💾 SAVED USER ID => ${SharedPreferencesHelper.getUserId()}");
        if (!context.mounted) return response;
        CustomToast.success(context: context, title: response['message']?.toString() ?? 'Login successful');
        await Future.delayed(const Duration(milliseconds: 500));

        if (!context.mounted) return response;

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AppBottomNavBar()));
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


  Future<dynamic> forgotPasswordRepo(dynamic data, BuildContext context) async {
    try {
      final response = await baseDioServices.post(
        ApiEndpoints.forgotPassword,
        data,
      );

      debugPrint("FORGOT PASSWORD REPO RESPONSE => $response");

      if (response['success'] == true) {
        if (context.mounted) {
          CustomToast.success(
            context: context,
            title: response['message']?.toString() ??
                'OTP sent to email',
          );
        }

        return response;
      }

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: response['message']?.toString() ??
              'Something went wrong',
        );
      }

      return response;
    } catch (e, s) {
      debugPrint("========== FORGOT PASSWORD REPOSITORY ERROR ==========");
      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);
      debugPrint("=======================================================");

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: e.toString(),
        );
      }

      return null;
    }
  }


  Future<dynamic> resetPasswordRepo(
      dynamic data,
      BuildContext context,
      ) async {
    try {
      final response = await baseDioServices.post(
        ApiEndpoints.resetPassword,
        data,
      );

      debugPrint(
        "RESET PASSWORD REPO RESPONSE => $response",
      );


      if (response['success'] == true) {
        if (context.mounted) {
          CustomToast.success(
            context: context,
            title: response['message']?.toString() ??
                'Password changed successfully',
          );
        }

        return response;
      }

      // ==============================
      // API ERROR
      // ==============================

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: response['message']?.toString() ??
              'Something went wrong',
        );
      }

      return response;
    } catch (e, s) {
      debugPrint(
        "========== RESET PASSWORD REPOSITORY ERROR ==========",
      );

      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");

      debugPrintStack(
        stackTrace: s,
      );

      debugPrint(
        "=======================================================",
      );

      if (context.mounted) {
        CustomToast.error(
          context: context,
          title: e.toString(),
        );
      }

      return null;
    }
  }


}
