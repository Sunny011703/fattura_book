import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/helper/widget_helper.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/auth_controller.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {


  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;


  void _toggleMode(bool isLogin) {
    final authVM = context.read<AuthController>();

    authVM.isLogin = isLogin;

    _formKey.currentState?.reset();

    setState(() {});
  }


  @override
  Widget build(BuildContext context) {
    final authVM= context.watch<AuthController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.darkBackground,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.darkBackground,
        body: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.darkBackground,
                      AppColors.darkSecondary,
                      AppColors.darkBackground,
                    ],
                    stops: [0.0, 0.50, 1.0],
                  ),
                ),
              ),
            ),
            // Decorative circles
            Positioned(
              top: -170,
              left: -130,
              child: Container(
                height: 420,
                width: 420,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withOpacity(0.10),
                ),
              ),
            ),
            Positioned(
              bottom: -210,
              right: -150,
              child: Container(
                height: 450,
                width: 450,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryLight.withOpacity(0.07),
                ),
              ),
            ),

            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 22,
                  ),
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 680),
                    padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
                    decoration: BoxDecoration(
                      color: AppColors.darkCard.withOpacity(0.93),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: AppColors.primaryLight.withOpacity(0.14),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.28),
                          blurRadius: 45,
                          spreadRadius: 2,
                          offset: const Offset(0, 22),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Logo & title (same as before)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(19),
                                  border: Border.all(
                                      color: AppColors.primaryLight.withOpacity(0.10)),
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    const Icon(
                                      Iconsax.receipt_2,
                                      size: 29,
                                      color: AppColors.primaryLight,
                                    ),
                                    Positioned(
                                      top: 10,
                                      right: 10,
                                      child: Container(
                                        height: 7,
                                        width: 7,
                                        decoration: const BoxDecoration(
                                          color: AppColors.gold,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                     Text(
                                      'FatturaBook',
                                      style: TextStyle(
                                        color: AppColors.darkForeground,
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.8,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Follow Up Smarter. Get Paid Faster.',
                                      style: TextStyle(
                                        color: AppColors.darkMutedForeground,
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.05,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                           SizedBox(height:25.h),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: CustomText(
                              text: authVM.isLogin ? 'Welcome Back' : 'Create Account',
                              fontSize: 18.sp,
                              color: AppColors.darkForeground,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1.2,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 10),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: CustomText(
                              text: authVM.isLogin
                                  ? 'Sign in to your account to continue.'
                                  : 'Sign up with your email and password, or create an account.',
                              color: AppColors.darkMutedForeground,
                              fontSize: 12.sp,
                              height: 1.45,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height:20.h),
                          Container(
                            height: 60,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.07),
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                color: AppColors.primaryLight.withOpacity(0.08),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: WidgetHelper.buildToggleButton(
                                    label: 'Sign In',
                                    icon: Iconsax.login_1,
                                    isActive: authVM.isLogin,
                                    onTap: () {
                                      if (authVM.isLogin) return;
                                      _toggleMode(true);
                                    },
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: WidgetHelper.buildToggleButton(
                                    label: 'Create Account',
                                    icon: Iconsax.user_add,
                                    isActive: !authVM.isLogin,
                                    onTap: () {
                                      if (!authVM.isLogin) return;
                                      _toggleMode(false);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                           SizedBox(height: 20.h),

                          if (!authVM.isLogin) ...[
                            CustomTextField(
                              controller: authVM.nameController,
                              label: "Your Name",
                              hint: "Anita Sharma",
                              prefixIcon: Iconsax.user,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please enter your name';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 17),
                          ],

                          CustomTextField(
                            controller: authVM.emailController,
                            label: 'Email',
                            hint: 'you@company.com',
                            prefixIcon: Iconsax.sms,
                            keyboardType: TextInputType.emailAddress,
                          ),

                          if (!authVM.isLogin) ...[
                            const SizedBox(height: 17),
                            CustomTextField(
                              controller: authVM.mobileController,
                              label: 'Mobile (Optional)',
                              hint: '+91 98765 43210',
                              maxLength: 10,
                              prefixIcon: Iconsax.call,
                              keyboardType: TextInputType.phone,
                              validator: (_) => null,
                            ),
                          ],

                          SizedBox(height: 17.h),

                          CustomTextField(
                            controller: authVM.passwordController,
                            label: 'Password',
                            hint: 'At least 8 characters',
                            prefixIcon: Iconsax.lock,
                            obscureText: _obscurePassword,
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              icon: Icon(
                                _obscurePassword ? Iconsax.eye : Iconsax.eye_slash,
                                size: 19,
                                color: AppColors.darkMutedForeground,
                              ),
                            ),
                          ),

                          if (!authVM.isLogin) ...[
                            const SizedBox(height: 17),
                            CustomTextField(
                              controller: authVM.confirmController,
                              label: 'Confirm Password',
                              hint: 'Re-enter your password',
                              prefixIcon: Iconsax.lock,

                              obscureText: _obscureConfirm,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _obscureConfirm = !_obscureConfirm;
                                  });
                                },
                                icon: Icon(
                                  _obscureConfirm ? Iconsax.eye : Iconsax.eye_slash,
                                  size: 19,
                                  color: AppColors.darkMutedForeground,
                                ),
                              ),
                            ),
                          ],
                          if (authVM.isLogin) ...[
                            const SizedBox(height: 9),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: AppColors.primary,
                                    builder: (sheetContext) {
                                      bool obscureNewPassword = true;

                                      return StatefulBuilder(
                                        builder: (context, setModalState) {
                                          return Padding(
                                            padding: EdgeInsets.only(
                                              bottom: MediaQuery.of(context).viewInsets.bottom,
                                            ),
                                            child: Container(
                                              padding: EdgeInsets.fromLTRB(
                                                20.w,
                                                12.h,
                                                20.w,
                                                24.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Theme.of(context).scaffoldBackgroundColor,
                                                borderRadius: BorderRadius.vertical(
                                                  top: Radius.circular(28.r),
                                                ),
                                              ),
                                              child: SingleChildScrollView(
                                                child: Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Center(
                                                      child: Container(
                                                        height: 4.h,
                                                        width: 42.w,
                                                        decoration: BoxDecoration(
                                                          color: Colors.grey.withOpacity(0.30),
                                                          borderRadius: BorderRadius.circular(10.r),
                                                        ),
                                                      ),
                                                    ),

                                                    SizedBox(height: 22.h),

                                                    Row(
                                                      children: [

                                                        Container(
                                                          height: 46.h,
                                                          width: 46.w,
                                                          decoration: BoxDecoration(
                                                            color: AppColors.primary.withOpacity(0.10),
                                                            borderRadius: BorderRadius.circular(14.r),
                                                          ),
                                                          child: Icon(
                                                            Iconsax.lock,
                                                            color: AppColors.primary,
                                                            size: 23.sp,
                                                          ),
                                                        ),

                                                        SizedBox(width: 12.w),

                                                        Expanded(
                                                          child: Column(
                                                            crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                            children: [

                                                              CustomText(
                                                                text: 'Reset Password',
                                                                fontSize: 19.sp,
                                                                fontWeight: FontWeight.w700,
                                                                color: AppColors.white,
                                                              ),

                                                              SizedBox(height: 3.h),

                                                              CustomText(
                                                                text: authVM.isEmailVerified
                                                                    ? 'Enter OTP and create a new password'
                                                                    : 'Enter your email to receive OTP',
                                                                fontSize: 11.5.sp,
                                                                color: AppColors.grey,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),

                                                    SizedBox(height: 24.h),
                                                    CustomText(
                                                      text: 'Email Address',
                                                      fontSize: 12.5.sp,
                                                      fontWeight: FontWeight.w600,
                                                      color: AppColors.white,
                                                    ),

                                                    SizedBox(height: 8.h),

                                                    CustomTextField(
                                                      hint: 'Enter email address',
                                                      controller: authVM.emailController,
                                                      enabled: !authVM.isEmailVerified,
                                                      keyboardType: TextInputType.emailAddress,
                                                    ),

                                                    if (authVM.isEmailVerified) ...[

                                                      SizedBox(height: 16.h),

                                                      CustomText(
                                                        text: 'OTP',
                                                        fontSize: 12.5.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: AppColors.white,
                                                      ),

                                                      SizedBox(height: 8.h),

                                                      CustomTextField(
                                                        hint: 'Enter OTP',
                                                        controller: authVM.otpController,
                                                        keyboardType: TextInputType.number,
                                                      ),

                                                      SizedBox(height: 16.h),

                                                      CustomText(
                                                        text: 'New Password',
                                                        fontSize: 12.5.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: AppColors.white,
                                                      ),

                                                      SizedBox(height: 8.h),

                                                      CustomTextField(
                                                        hint: 'Enter new password',
                                                        controller: authVM.newPasswordController,
                                                        obscureText: obscureNewPassword,

                                                        suffixIcon: IconButton(
                                                          onPressed: () {
                                                            setModalState(() {
                                                              obscureNewPassword =
                                                              !obscureNewPassword;
                                                            });
                                                          },
                                                          icon: Icon(
                                                            obscureNewPassword
                                                                ? Iconsax.eye
                                                                : Iconsax.eye_slash,
                                                            size: 19.sp,
                                                            color: AppColors.darkMutedForeground,
                                                          ),
                                                        ),
                                                      ),
                                                    ],

                                                    SizedBox(height: 22.h),
                                                    CustomButton(
                                                      isLoading: authVM.isLoading,
                                                      text: authVM.isEmailVerified ? 'Reset Password' : 'Send OTP',

                                                      onPressed: () async {
                                                        if (!authVM.isEmailVerified) {

                                                          if (authVM.emailController.text.trim().isEmpty) {
                                                            return;
                                                          }
                                                          await authVM.forgotPasswordApi(context);
                                                          setModalState(() {});
                                                        }

                                                        else {
                                                          await authVM.resetPasswordApi(context);
                                                        }
                                                      },
                                                      icon: authVM.isEmailVerified ? Iconsax.refresh : Iconsax.sms,
                                                    ),

                                                    SizedBox(height: 8.h),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ).whenComplete(() {
                                    // Agar zarurat ho to controllers clear kar sakte ho.
                                  });
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                    color: AppColors.primaryLight,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ] else ...[
                            const SizedBox(height: 10),
                            Text(
                              'At least 8 characters. You can change it later from Settings.',
                              style: TextStyle(
                                color: AppColors.darkMutedForeground.withOpacity(0.82),
                                fontSize: 11.5,
                                height: 1.35,
                              ),
                            ),
                          ],

                          const SizedBox(height: 23),

                          CustomButton(
                            isLoading: authVM.isLoading,
                            text: authVM.isLogin ? 'Sign In' : 'Create Account',
                            icon: authVM.isLogin ? Iconsax.login_1 : Iconsax.user_add,
                            onPressed: () async {
                              if (authVM.isLogin) {
                                await authVM.loginApi(context);
                              } else {
                                final success = await authVM.authApi(context);

                                if (success == true && mounted) {
                                  _toggleMode(true);
                                }
                              }
                            },
                          ),
                          const SizedBox(height: 21),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                authVM.isLogin
                                    ? "Don't have an account?"
                                    : 'Already have an account?',
                                style: TextStyle(
                                  color: AppColors.darkMutedForeground,
                                  fontSize: 12.5,
                                ),
                              ),
                              const SizedBox(width: 3),
                              TextButton(
                                onPressed: () {
                                  _toggleMode(!authVM.isLogin);
                                },
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  authVM.isLogin ? 'Create Account' : 'Sign In',
                                  style: const TextStyle(
                                    color: AppColors.primaryLight,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Iconsax.shield_tick,
                                size: 14,
                                color: AppColors.primaryLight,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Secure & Simple Billing',
                                style: TextStyle(
                                  color: AppColors.darkMutedForeground.withOpacity(0.68),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _goldLine(),
                                const SizedBox(width: 7),
                                const Icon(
                                  Iconsax.star_1,
                                  size: 11,
                                  color: AppColors.gold,
                                ),
                                const SizedBox(width: 7),
                                _goldLine(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Footer
            Positioned(
              left: 0,
              right: 0,
              bottom: 12,
              child: SafeArea(
                top: false,
                child: Center(
                  child: Text(
                    'Powered by HRGlobes',
                    style: TextStyle(
                      color: AppColors.darkMutedForeground.withOpacity(0.40),
                      fontSize: 10,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _goldLine() {
    return Container(
      height: 1,
      width: 24,
      color: AppColors.gold.withOpacity(0.50),
    );
  }
}