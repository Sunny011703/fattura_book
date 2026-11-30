import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/auth_repository.dart';
import 'package:flutter/cupertino.dart';

class AuthController extends ChangeNotifier {
  bool isLoading = false;

  final myRepo = AuthRepository();

  bool _isLogin = true;

  bool get isLogin => _isLogin;

  set isLogin(bool value) {
    _isLogin = value;
    notifyListeners();
  }

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();


  bool isEmailVerified = false;


  final TextEditingController otpController = TextEditingController();

  Future<bool> authApi(BuildContext context) async {
    if (nameController.text.trim().isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please enter your name",
      );
      return false;
    }

    if (emailController.text.trim().isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please enter your email",
      );
      return false;
    }

    if (passwordController.text.trim().isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please enter your password",
      );
      return false;
    }

    if (passwordController.text.trim().length < 8) {
      CustomToast.error(
        context: context,
        title: "Password must be at least 8 characters",
      );
      return false;
    }

    if (confirmController.text.trim().isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please confirm your password",
      );
      return false;
    }

    if (passwordController.text.trim() != confirmController.text.trim()) {
      CustomToast.error(
        context: context,
        title: "Passwords do not match",
      );
      return false;
    }

    isLoading = true;
    notifyListeners();

    try {
      await myRepo.authRepository(
        {
          "name": nameController.text.trim(),
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
          "phone": mobileController.text.trim(),
        },
        context,
      );

      // Account successfully created
      return true;
    } catch (e) {
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loginApi(BuildContext context) async {
    if (emailController.text.trim().isEmpty) {
      CustomToast.error(context: context, title: "Please enter your email");
      return;
    }

    if (passwordController.text.trim().isEmpty) {
      CustomToast.error(context: context, title: "Please enter your password");
      return;
    }
    if (passwordController.text.trim().length < 8) {
      CustomToast.error(context: context, title: "Password must be at least 8 characters");
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      await myRepo.loginRepo({
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
        }, context,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }



  Future<void> forgotPasswordApi(BuildContext context) async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please enter email id",
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final response = await myRepo.forgotPasswordRepo(
        {
          "email": email,
        },
        context,
      );

      debugPrint("FORGOT PASSWORD API RESPONSE => $response");

      // ==========================================
      // OTP SUCCESS
      // ==========================================

      if (response != null && response['success'] == true) {
        isEmailVerified = true;

        debugPrint(
          "OTP SENT SUCCESSFULLY => isEmailVerified = true",
        );

        // Repository already success toast dikha raha hai,
        // isliye yahan duplicate toast mat lagana.

        notifyListeners();
      } else {
        isEmailVerified = false;
        notifyListeners();
      }
    } catch (e, s) {
      debugPrint("FORGOT PASSWORD API ERROR => $e");
      debugPrintStack(stackTrace: s);

      isEmailVerified = false;
      notifyListeners();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


  Future<void> resetPasswordApi(BuildContext context) async {
    final email = emailController.text.trim();
    final otp = otpController.text.trim();
    final newPassword = newPasswordController.text.trim();

    // ==============================
    // VALIDATION
    // ==============================

    if (email.isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please enter email id",
      );
      return;
    }

    if (otp.isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please enter OTP",
      );
      return;
    }

    if (newPassword.isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please Create New Password",
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      // ==============================
      // RESET PASSWORD API
      // ==============================

      final response = await myRepo.resetPasswordRepo(
        {
          "email": email,
          "otp": otp,

          // IMPORTANT:
          // Backend expects new_password
          "new_password": newPassword,
        },
        context,
      );

      debugPrint(
        "RESET PASSWORD API RESPONSE => $response",
      );

      // ==============================
      // SUCCESS
      // ==============================

      if (response != null &&
          response['success'] == true) {

        debugPrint("PASSWORD RESET SUCCESS");

        // Reset state
        isEmailVerified = false;

        emailController.clear();
        otpController.clear();
        newPasswordController.clear();

        notifyListeners();

        // Close BottomSheet
        if (context.mounted) {
          Navigator.of(context).pop();
        }
      }
    } catch (e, s) {
      debugPrint(
        "RESET PASSWORD API ERROR => $e",
      );

      debugPrintStack(
        stackTrace: s,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    confirmController.dispose();

    super.dispose();
  }
}