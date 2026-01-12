import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class CustomDropdown<T> extends StatefulWidget {
  final String? label;
  final String? hint;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final void Function(T?)? onChanged;
  final String? Function(T?)? validator;
  final bool isGlass;
  final Widget? prefixIcon;
  final bool enabled;

  const CustomDropdown({
    super.key,
    this.label,
    this.hint,
    this.value,
    required this.items,
    this.onChanged,
    this.validator,
    this.isGlass = true,
    this.prefixIcon,
    this.enabled = true,
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Focus(
          onFocusChange: (hasFocus) {
            setState(() => _isFocused = hasFocus);
          },
          child: widget.isGlass
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusL),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: _buildDropdown(isDark),
                  ),
                )
              : _buildDropdown(isDark),
        ),
      ],
    );
  }

  Widget _buildDropdown(bool isDark) {
    return Container(
      decoration: widget.isGlass
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.15),
                  Colors.white.withOpacity(0.05),
                ],
              ),
              border: Border.all(
                color: _isFocused
                    ? AppColors.primaryGradientStart
                    : (isDark ? AppColors.glassBorder : AppColors.lightDivider),
                width: _isFocused ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: _isFocused
                      ? AppColors.primaryGradientStart.withOpacity(0.2)
                      : Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            )
          : BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
              color: isDark ? AppColors.darkCard : AppColors.lightSurface,
              border: Border.all(
                color: _isFocused
                    ? AppColors.primaryGradientStart
                    : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
                width: _isFocused ? 2 : 1,
              ),
            ),
      child: DropdownButtonFormField<T>(
        value: widget.value,
        items: widget.items,
        onChanged: widget.enabled ? widget.onChanged : null,
        validator: widget.validator,
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
        ),
        dropdownColor: isDark ? AppColors.darkCard : AppColors.lightSurface,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: AppSizes.fontM,
          color: isDark ? AppColors.darkText : AppColors.lightText,
        ),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: AppSizes.fontM,
            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
          ),
          prefixIcon: widget.prefixIcon,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSizes.paddingL,
            vertical: AppSizes.paddingL,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusL),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusL),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusL),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
