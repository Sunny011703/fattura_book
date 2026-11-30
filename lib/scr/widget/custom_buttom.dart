import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  final IconData? icon;
  final bool iconAtStart;

  final double height;
  final double borderRadius;
  final double fontSize;

  final FontWeight fontWeight;

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? iconColor;

  final double iconSize;
  final double iconSpacing;

  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.iconAtStart = true,
    this.height = 45,
    this.borderRadius = 15,
    this.fontSize = 15.5,
    this.fontWeight = FontWeight.w700,
    this.backgroundColor = AppColors.primaryDark,
    this.foregroundColor = AppColors.white,
    this.iconColor,
    this.iconSize = 19,
    this.iconSpacing = 9,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: backgroundColor?.withOpacity(0.6),
          disabledForegroundColor: foregroundColor?.withOpacity(0.7),
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 21,
                width: 21,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    foregroundColor ?? AppColors.darkBackground,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null && iconAtStart) ...[
                    Icon(
                      icon,
                      size: iconSize,
                      color: iconColor ?? foregroundColor,
                    ),
                    SizedBox(width: iconSpacing),
                  ],

                  Text(
                    text,
                    style: GoogleFonts.dmSans(
                      fontSize: fontSize,
                      fontWeight: fontWeight,
                      color: foregroundColor,
                    ),
                  ),

                  if (icon != null && !iconAtStart) ...[
                    SizedBox(width: iconSpacing),
                    Icon(
                      icon,
                      size: iconSize,
                      color: iconColor ?? foregroundColor,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
