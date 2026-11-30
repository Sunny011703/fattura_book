import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/shared_preferences.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/auth_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/company_view_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/customer_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/email_template_viewModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/invoice_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/order_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/payment_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/theme_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/vendor_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/what_app_massage.dart';
import 'package:fattura_book_new_15_aug/scr/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

final formKey = GlobalKey<FormState>();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesHelper.init();
  WidgetsFlutterBinding.ensureInitialized();
  // await TokenService.init();
  await dotenv.load(fileName: ".env");
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  final themeController = ThemeController();
  themeController.loadTheme();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeController>.value(value: themeController),
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => CustomerController()),
        ChangeNotifierProvider(create: (_) => VendorController()),
        ChangeNotifierProvider(create: (_) => HomeController()),
        ChangeNotifierProvider(create: (_) => InvoiceController()),
        ChangeNotifierProvider(create: (_) => PaymentController()),
        ChangeNotifierProvider(create: (_) => OrderController()),
        ChangeNotifierProvider(create: (_) => WhatAppMassage()),
        ChangeNotifierProvider(create: (_) => CompanyViewModel()),
        ChangeNotifierProvider(create: (_) => EmailTemplateViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();

    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Fattura Book',
        themeMode: themeController.themeMode,
        theme: ThemeData(
          brightness: Brightness.light,
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.muted,
            brightness: Brightness.light,
          ),
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.darkBackground,
            brightness: Brightness.dark,
          ),
        ),

        home: const SplashScreen(),
      ),
    );
  }
}