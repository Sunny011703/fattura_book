import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;

  final double fontSize;
  final FontWeight fontWeight;
  final Color color;

  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  final double? height;
  final double? letterSpacing;

  final TextDecoration? decoration;
  final Color? decorationColor;

  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w500,
    this.color = AppColors.foreground,
    this.textAlign = TextAlign.start,
    this.maxLines,
    this.overflow,
    this.height,
    this.letterSpacing,
    this.decoration,
    this.decorationColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.dmSans(
        fontSize: fontSize.sp,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing?.w,
        decoration: decoration,
        decorationColor: decorationColor,
      ),
    );
  }
}