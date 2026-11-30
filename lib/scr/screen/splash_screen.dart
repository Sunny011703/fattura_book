import 'dart:async';

import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/shared_preferences.dart' show SharedPreferencesHelper;
import 'package:fattura_book_new_15_aug/scr/screen/app_bottom_nav_bar.dart';
import 'package:fattura_book_new_15_aug/scr/screen/home_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/intro_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _pulseController;

  late Animation<double> _logoScale;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _textSlide;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _mainController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
    _logoScale = Tween<double>(begin: 0.65, end: 1.0).animate(CurvedAnimation(
        parent: _mainController,
        curve: Curves.easeOutBack,
      ));
    _fadeAnimation = CurvedAnimation(parent: _mainController, curve: const Interval(0.05, 0.90, curve: Curves.easeInOut));
    _textSlide = Tween<Offset>(begin: const Offset(0, 0.30), end: Offset.zero).animate(CurvedAnimation(parent: _mainController, curve: const Interval(0.30, 1.0, curve: Curves.easeOutCubic)));
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.90, end: 1.08).animate(CurvedAnimation(parent: _pulseController,curve: Curves.easeInOut));
    _mainController.forward();

    _navigateToNextScreen();
  }

  void _navigateToNextScreen() {
    Timer(
      const Duration(seconds: 3),
          () {
        if (!mounted) return;

        final token = SharedPreferencesHelper.getToken();

        final Widget nextScreen;

        if (token.isNotEmpty) {
          nextScreen =  AppBottomNavBar();
        } else {
          // nextScreen = const LoginScreen();
          nextScreen = const OnboardingScreen();
        }

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => nextScreen,
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _mainController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.background,
                    AppColors.primary.withOpacity(0.025),
                    AppColors.background,
                  ],
                  stops: const [
                    0.0,
                    0.50,
                    1.0,
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: -85,
            right: -75,
            child: Container(
              height: 210,
              width: 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.045),
              ),
            ),
          ),

          Positioned(
            top: -30,
            right: 20,
            child: Container(
              height: 105,
              width: 105,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.gold.withOpacity(0.12),
                  width: 1,
                ),
              ),
            ),
          ),

          Positioned(
            bottom: -90,
            left: -80,
            child: Container(
              height: 220,
              width: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.035),
              ),
            ),
          ),

          Positioned(
            top: size.height * 0.20,
            left: 32,
            child: _buildDot(
              size: 6,
              color: AppColors.gold.withOpacity(0.35),
            ),
          ),

          Positioned(
            top: size.height * 0.26,
            right: 34,
            child: _buildDot(
              size: 4,
              color: AppColors.primary.withOpacity(0.25),
            ),
          ),

          Positioned(
            bottom: size.height * 0.22,
            right: 40,
            child: _buildDot(
              size: 5,
              color: AppColors.gold.withOpacity(0.30),
            ),
          ),

          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _logoScale,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SizedBox(
                        height: 220,
                        width: 220,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              height: 205,
                              width: 205,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary.withOpacity(0.025),
                              ),
                            ),

                            Container(
                              height: 182,
                              width: 182,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.gold.withOpacity(0.10),
                                  width: 1,
                                ),
                              ),
                            ),

                            Container(
                              height: 156,
                              width: 156,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color:
                                  AppColors.primary.withOpacity(0.055),
                                  width: 1,
                                ),
                              ),
                            ),

                            Container(
                              height: 126,
                              width: 126,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary.withOpacity(0.08),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primaryDark
                                        .withOpacity(0.10),
                                    blurRadius: 35,
                                    spreadRadius: 4,
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              height: 116,
                              width: 116,
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: AppColors.card,
                                borderRadius: BorderRadius.circular(34),
                                border: Border.all(
                                  color:
                                  AppColors.primary.withOpacity(0.08),
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primaryDark.withOpacity(0.13),
                                    blurRadius: 30,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 15),
                                  ),
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.75),
                                    blurRadius: 8,
                                    offset: const Offset(-4, -4),
                                  ),
                                ],
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      AppColors.primary,
                                      AppColors.primaryDark,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(28),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                      AppColors.primaryDark.withOpacity(
                                        0.20,
                                      ),
                                      blurRadius: 18,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Positioned(
                                      top: 10,
                                      left: 12,
                                      child: Container(
                                        height: 35,
                                        width: 35,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white.withOpacity(
                                            0.07,
                                          ),
                                        ),
                                      ),
                                    ),

                                    const Icon(
                                      Iconsax.receipt_2,
                                      size: 43,
                                      color: AppColors.white,
                                    ),

                                    Positioned(
                                      right: 11,
                                      bottom: 11,
                                      child: ScaleTransition(
                                        scale: _pulseAnimation,
                                        child: Container(
                                          height: 13,
                                          width: 13,
                                          decoration: BoxDecoration(
                                            color: AppColors.gold,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color:
                                              Colors.white.withOpacity(
                                                0.85,
                                              ),
                                              width: 2,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColors.gold
                                                    .withOpacity(0.50),
                                                blurRadius: 12,
                                                spreadRadius: 1,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: 25,
                              right: 43,
                              child: ScaleTransition(
                                scale: _pulseAnimation,
                                child: Container(
                                  height: 7,
                                  width: 7,
                                  decoration: BoxDecoration(
                                    color: AppColors.gold,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  SlideTransition(
                    position: _textSlide,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        children: [
                          Text(
                            'FatturaBook',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1.4,
                              height: 1.0,
                              color: AppColors.foreground,
                            ),
                          ),

                          const SizedBox(height: 13),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                height: 1.5,
                                width: 30,
                                decoration: BoxDecoration(
                                  color: AppColors.gold.withOpacity(0.80),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              const SizedBox(width: 9),
                              Container(
                                height: 6,
                                width: 6,
                                decoration: const BoxDecoration(
                                  color: AppColors.gold,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 9),
                              Container(
                                height: 1.5,
                                width: 30,
                                decoration: BoxDecoration(
                                  color: AppColors.gold.withOpacity(0.80),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.card.withOpacity(0.75),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color:
                                AppColors.primary.withOpacity(0.06),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              'Smart Billing  •  Simple Business',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.25,
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 48),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        SizedBox(
                          width: 105,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: LinearProgressIndicator(
                              minHeight: 3,
                              backgroundColor:
                              AppColors.primary.withOpacity(0.08),
                              valueColor:
                              const AlwaysStoppedAnimation<Color>(
                                AppColors.primary,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 11),

                        Text(
                          'Getting things ready...',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.25,
                            color: AppColors.mutedForeground.withOpacity(
                              0.65,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 25,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SafeArea(
                top: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 27,
                      width: 27,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.06),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Iconsax.shield_tick,
                        size: 14,
                        color: AppColors.primary.withOpacity(0.65),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Secure & Encrypted',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.25,
                        color: AppColors.mutedForeground.withOpacity(0.65),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot({required double size, required Color color}) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}