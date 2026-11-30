import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/screen/customers_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/new_invoice_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/payment_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/user_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fattura_book_new_15_aug/scr/screen/home_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class AppBottomNavBar extends StatefulWidget {
  const AppBottomNavBar({super.key});

  @override
  State<AppBottomNavBar> createState() => _AppBottomNavBarState();
}

class _AppBottomNavBarState extends State<AppBottomNavBar> {
  int currentIndex = 0;

  final Map<int, int> badges = const {4: 3};

  final List<Widget> _screens = const [
    HomeScreen(),
    NewInvoiceScreen(isBack: false),
    CustomersScreen(isBack: false),
    PaymentScreen(isBack: false),
    UserProfileScreen(isBack: false),
  ];

  void _changeTab(int index) {
    if (currentIndex == index) return;

    setState(() {
      currentIndex = index;
    });
  }

  Future<bool> _onWillPop() async {
    if (currentIndex != 0) {
      setState(() {
        currentIndex = 0;
      });
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: isDark
            ? AppColors.darkBackground
            : AppColors.background,

        body: IndexedStack(
          index: currentIndex,
          children: _screens,
        ),

        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 8.w,
              vertical: 2.h,
            ),
            child: SizedBox(
              height: 60.h,
              child: Container(
                decoration: BoxDecoration(
                  // Bottom bar background
                  color: isDark
                      ? AppColors.darkCard
                      : AppColors.card,

                  borderRadius: BorderRadius.circular(19.r),

                  // Border
                  border: Border.all(
                    color: isDark
                        ? AppColors.darkCard
                        : AppColors.border,
                    width: 1,
                  ),

                  // Shadow
                  boxShadow: [
                    BoxShadow(
                      color: isDark
                          ? Colors.black.withOpacity(0.20)
                          : Colors.black.withOpacity(0.07),
                      blurRadius: 12,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),

                child: Row(
                  children: List.generate(
                    _items.length,
                        (index) {
                      return Expanded(
                        child: _NavButton(
                          item: _items[index],
                          selected: currentIndex == index,
                          badgeCount: badges[index] ?? 0,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            _changeTab(index);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static const List<_NavItem> _items = [
    _NavItem(
      icon: Iconsax.home_2,
      activeIcon: Iconsax.home_2,
      label: 'Home',
    ),
    _NavItem(
      icon: Iconsax.receipt_2,
      activeIcon: Iconsax.receipt_2,
      label: 'Invoices',
    ),
    _NavItem(
      icon: Iconsax.people,
      activeIcon: Iconsax.people,
      label: 'Parties',
    ),
    _NavItem(
      icon: Iconsax.wallet_2,
      activeIcon: Iconsax.wallet_2,
      label: 'Payments',
    ),
    _NavItem(
      icon: Iconsax.user,
      activeIcon: Iconsax.user,
      label: 'Profile',
    ),
  ];
}

class _NavButton extends StatelessWidget {
  final _NavItem item;
  final bool selected;
  final int badgeCount;
  final VoidCallback onTap;

  const _NavButton({
    required this.item,
    required this.selected,
    required this.badgeCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    // Selected color
    final Color activeColor = AppColors.primary;

    // Unselected icon + text
    final Color inactiveColor = isDark
        ? AppColors.darkMutedForeground
        : AppColors.mutedForeground;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: Material(
        borderRadius: BorderRadius.circular(30.r),

        // Button background
        color: isDark
            ? AppColors.darkCard
            : AppColors.card,

        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(30.r),

          splashColor: activeColor.withOpacity(0.10),
          highlightColor: activeColor.withOpacity(0.05),

          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,

              width: 58.w,
              height: 50.h,

              decoration: BoxDecoration(
                // Selected item background
                color: selected
                    ? activeColor.withOpacity(
                  isDark ? 0.14 : 0.10,
                )
                    : Colors.transparent,

                borderRadius: BorderRadius.circular(17.r),

                border: selected
                    ? Border.all(
                  color: activeColor.withOpacity(
                    isDark ? 0.10 : 0.08,
                  ),
                )
                    : null,
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedScale(
                        scale: selected ? 1.08 : 1.0,
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,

                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),

                          child: Icon(
                            selected
                                ? item.activeIcon
                                : item.icon,

                            key: ValueKey(selected),

                            size: selected ? 23.sp : 21.sp,

                            color: selected
                                ? activeColor
                                : inactiveColor,
                          ),
                        ),
                      ),

                      // Badge
                      // if (badgeCount > 0)
                      //   Positioned(
                      //     right: -6,
                      //     top: -4,
                      //     child: _Badge(
                      //       count: badgeCount,
                      //       bgColor: isDark
                      //           ? AppColors.darkCard
                      //           : AppColors.card,
                      //     ),
                      //   ),
                    ],
                  ),

                  SizedBox(height: 2.h),

                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,

                    style: TextStyle(
                      fontSize: selected ? 10.5.sp : 10.sp,

                      fontWeight: selected
                          ? FontWeight.w700
                          : FontWeight.w500,

                      color: selected
                          ? activeColor
                          : inactiveColor,

                      letterSpacing: 0.1,
                    ),

                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}