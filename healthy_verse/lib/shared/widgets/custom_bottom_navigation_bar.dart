import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<BottomNavItem> items;
  final bool isGlass;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.isGlass = true,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isGlass) {
      return ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: AppSizes.bottomNavHeight + MediaQuery.of(context).padding.bottom,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        AppColors.darkSurface.withOpacity(0.9),
                        AppColors.darkBackground.withOpacity(0.9),
                      ]
                    : [
                        Colors.white.withOpacity(0.9),
                        AppColors.lightBackground.withOpacity(0.9),
                      ],
              ),
              border: Border(
                top: BorderSide(
                  color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                  width: 0.5,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: _buildNavItems(context, isDark),
          ),
        ),
      );
    }

    return Container(
      height: AppSizes.bottomNavHeight + MediaQuery.of(context).padding.bottom,
      decoration: BoxDecoration(
        color: backgroundColor ?? (isDark ? AppColors.darkSurface : AppColors.lightSurface),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: _buildNavItems(context, isDark),
    );
  }

  Widget _buildNavItems(BuildContext context, bool isDark) {
    return SafeArea(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
          items.length,
          (index) => _buildNavItem(context, index, isDark),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, int index, bool isDark) {
    final item = items[index];
    final isSelected = currentIndex == index;
    final color = isSelected
        ? (selectedColor ?? AppColors.primaryGradientStart)
        : (unselectedColor ?? (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary));

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: AppSizes.animationNormal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryGradientStart.withOpacity(0.15),
                    AppColors.primaryGradientEnd.withOpacity(0.15),
                  ],
                ),
                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: AppSizes.animationNormal,
              child: item.badge != null && item.badge! > 0
                  ? Badge(
                      label: Text(
                        item.badge! > 99 ? '99+' : item.badge.toString(),
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: Icon(
                        isSelected ? item.activeIcon : item.icon,
                        color: color,
                        size: isSelected ? 28 : 24,
                      ),
                    )
                  : Icon(
                      isSelected ? item.activeIcon : item.icon,
                      color: color,
                      size: isSelected ? 28 : 24,
                    ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: AppSizes.animationNormal,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: isSelected ? AppSizes.fontS : AppSizes.fontXS,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
              child: Text(item.label),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final int? badge;

  const BottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.badge,
  });
}

class FloatingBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<BottomNavItem> items;
  final VoidCallback? onCenterButtonTap;
  final IconData centerButtonIcon;

  const FloatingBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.onCenterButtonTap,
    this.centerButtonIcon = Icons.add,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.all(20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.radiusXXL),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        AppColors.darkSurface.withOpacity(0.9),
                        AppColors.darkCard.withOpacity(0.9),
                      ]
                    : [
                        Colors.white.withOpacity(0.9),
                        AppColors.lightBackground.withOpacity(0.9),
                      ],
              ),
              borderRadius: BorderRadius.circular(AppSizes.radiusXXL),
              border: Border.all(
                color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ...List.generate(
                  items.length ~/ 2,
                  (index) => _buildNavItem(context, index, isDark),
                ),
                _buildCenterButton(context),
                ...List.generate(
                  items.length - items.length ~/ 2,
                  (index) => _buildNavItem(context, index + items.length ~/ 2, isDark),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, int index, bool isDark) {
    final item = items[index];
    final isSelected = currentIndex == index;
    final color = isSelected
        ? AppColors.primaryGradientStart
        : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary);

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? item.activeIcon : item.icon,
              color: color,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppSizes.fontXS,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterButton(BuildContext context) {
    return GestureDetector(
      onTap: onCenterButtonTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryGradientStart.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Icon(
          centerButtonIcon,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
