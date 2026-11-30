import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class HelperWidget {
  HelperWidget._();

  static Widget buildThemeButton(BuildContext context) {
    return Consumer<ThemeController>(
      builder: (context, themeController, child) {
        final bool isDark = themeController.isDark;

        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          child: GestureDetector(
            onTap: () {
              themeController.toggleTheme();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 52,
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
              ),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.primary.withOpacity(0.12)
                    : AppColors.muted,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark
                      ? AppColors.primaryLight.withOpacity(0.12)
                      : AppColors.border,
                ),
              ),
              child: Row(
                children: [
                  // =================================================
                  // ICON
                  // =================================================

                  Container(
                    height: 34,
                    width: 34,
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.primary
                          : AppColors.card,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isDark
                          ? Iconsax.moon
                          : Iconsax.sun_1,
                      size: 18,
                      color: isDark
                          ? AppColors.darkForeground
                          : AppColors.primaryDark,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // =================================================
                  // TEXT
                  // =================================================

                  Expanded(
                    child: Text(
                      isDark ? 'Dark Mode' : 'Light Mode',
                      style: TextStyle(
                        color: isDark
                            ? AppColors.darkForeground
                            : AppColors.foreground,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  // =================================================
                  // SWITCH
                  // =================================================

                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 26,
                    width: 46,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.primary
                          : AppColors.border,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: AnimatedAlign(
                      duration: const Duration(milliseconds: 250),
                      alignment: isDark
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkForeground
                              : AppColors.primaryDark,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}