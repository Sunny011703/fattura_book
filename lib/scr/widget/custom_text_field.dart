import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;

  final String? label;
  final String hint;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool compact;
  final int maxLines;
  final int? minLines;
  final int? maxLength;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;

  const CustomTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.label,
    required this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.compact = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  String? _errorText;

  void _validate(String value) {
    if (widget.validator == null) return;

    final error = widget.validator!(value);

    if (_errorText != error && mounted) {
      setState(() {
        _errorText = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color foreground = isDark
        ? AppColors.darkForeground
        : AppColors.foreground;

    final Color mutedForeground = isDark
        ? AppColors.darkMutedForeground
        : AppColors.mutedForeground;

    final Color background = isDark
        ? AppColors.darkBackground
        : AppColors.background;

    final Color borderColor = isDark ? AppColors.darkCard : AppColors.border;

    final Color cardColor = isDark ? AppColors.darkCard : AppColors.card;

    final Color primaryColor = AppColors.primary;

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.compact ? 12 : 14),
      borderSide: BorderSide(color: borderColor, width: 1),
    );


    if (widget.compact) {
      return TextFormField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        onTap: widget.onTap,

        maxLines: widget.obscureText ? 1 : widget.maxLines,
        minLines: widget.minLines,
        maxLength: widget.maxLength,

        onChanged: (value) {
          _validate(value);
          widget.onChanged?.call(value);
        },

        style: TextStyle(
          color: foreground,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),

        cursorColor: primaryColor,

        decoration: InputDecoration(
          hintText: widget.hint,

          hintStyle: TextStyle(
            color: mutedForeground.withOpacity(0.70),
            fontSize: 13,
          ),

          prefixIcon: widget.prefixIcon != null
              ? Icon(
                  widget.prefixIcon,
                  size: 18,
                  color: mutedForeground.withOpacity(0.70),
                )
              : null,

          suffixIcon: widget.suffixIcon,

          isDense: true,
          filled: true,

          fillColor: isDark ? background.withOpacity(0.25) : cardColor,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 9,
          ),

          border: border,
          enabledBorder: border,

          focusedBorder: border.copyWith(
            borderSide: BorderSide(
              color: primaryColor.withOpacity(0.65),
              width: 1.2,
            ),
          ),

          errorBorder: border,
          focusedErrorBorder: border,

          errorStyle: const TextStyle(fontSize: 0, height: 0),

          counterText: '',
        ),
      );
    }

    // =========================
    // NORMAL TEXT FIELD
    // =========================

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null && widget.label!.trim().isNotEmpty) ...[
          Text(
            widget.label!,
            style: TextStyle(
              color: foreground,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 8),
        ],

        TextFormField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          obscureText: widget.obscureText,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          onTap: widget.onTap,

          maxLines: widget.obscureText ? 1 : widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,

          onChanged: (value) {
            _validate(value);
            widget.onChanged?.call(value);
          },

          autovalidateMode: AutovalidateMode.disabled,

          style: TextStyle(
            color: foreground,
            fontSize: 14.5,
            fontWeight: FontWeight.w500,
          ),

          cursorColor: primaryColor,

          decoration: InputDecoration(
            hintText: widget.hint,

            hintStyle: TextStyle(
              color: mutedForeground.withOpacity(0.70),
              fontSize: 13.5,
            ),

            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    size: 19,
                    color: mutedForeground.withOpacity(0.70),
                  )
                : null,

            suffixIcon: widget.suffixIcon,

            filled: true,

            fillColor: isDark ? background.withOpacity(0.25) : cardColor,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 16,
            ),

            border: border,
            enabledBorder: border,

            focusedBorder: border.copyWith(
              borderSide: BorderSide(
                color: primaryColor.withOpacity(0.65),
                width: 1.2,
              ),
            ),

            errorBorder: border,
            focusedErrorBorder: border,

            errorStyle: const TextStyle(fontSize: 0, height: 0),

            counterText: '',
          ),
        ),
      ],
    );
  }
}
