import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class CustomDropdown<T> extends StatefulWidget {
  final T? value;
  final String? label;
  final String hint;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final bool compact;
  final bool enabled;
  final Color? fillColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? borderColor;
  const CustomDropdown({
    super.key,
    this.value,
    this.label,
    required this.hint,
    this.prefixIcon,
    this.suffixIcon,
    required this.items,
    this.onChanged,
    this.validator,
    this.compact = false,
    this.enabled = true,
    this.fillColor,
    this.textColor,
    this.hintColor,
    this.borderColor,
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T>
    extends State<CustomDropdown<T>> {
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = widget.textColor ?? (isDark ? AppColors.darkForeground : AppColors.foreground);
    final Color hintColor = widget.hintColor ?? (isDark ? AppColors.darkMutedForeground : AppColors.mutedForeground);
    final Color fieldColor = widget.fillColor ?? (isDark ? AppColors.darkBackground.withOpacity(0.25) : AppColors.card);
    final Color borderColor = widget.borderColor ?? AppColors.primaryLight.withOpacity(0.11);
    final OutlineInputBorder border =
    OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.compact ? 12 : 14),
      borderSide: BorderSide(color: borderColor, width: 1),
    );
    final Widget dropdown = DropdownButtonFormField<T>(
      value: widget.value,
      items: widget.items,
      onChanged:
      widget.enabled ? widget.onChanged : null,
      validator: widget.validator,
      isExpanded: true,
      icon: Icon(
        Iconsax.arrow_down_1,
        size: widget.compact ? 17 : 19,
        color: hintColor.withOpacity(0.85),
      ),

      style: TextStyle(
        color: textColor,
        fontSize: widget.compact ? 13.5 : 14.5,
        fontWeight: FontWeight.w500,
      ),

      dropdownColor: isDark ? AppColors.darkCard : AppColors.card,
      borderRadius: BorderRadius.circular(14),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: TextStyle(
          color: hintColor.withOpacity(0.70),
          fontSize: widget.compact ? 13 : 13.5,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: widget.prefixIcon != null ? Icon(
          widget.prefixIcon,
          size: widget.compact ? 18 : 19,
          color: hintColor.withOpacity(0.70),
        ) : null,
        suffixIcon: widget.suffixIcon,
        isDense: widget.compact,
        filled: true,
        fillColor: fieldColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: widget.compact ? 12 : 15,
          vertical: widget.compact ? 9 : 16,
        ),
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        errorBorder: border,
        focusedErrorBorder: border,
        errorStyle: const TextStyle(
          fontSize: 0,
          height: 0,
        ),
      ),
    );
    if (widget.compact) {
      return dropdown;
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null &&
            widget.label!.trim().isNotEmpty) ...[
          Text(
            widget.label!,
            style: TextStyle(
              color: textColor,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 8),
        ],

        dropdown,
      ],
    );
  }
}