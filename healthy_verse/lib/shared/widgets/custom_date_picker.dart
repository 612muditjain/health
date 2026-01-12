import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/constants.dart';

class CustomDatePicker extends StatelessWidget {
  final String? label;
  final String? hint;
  final DateTime? selectedDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final Function(DateTime) onDateSelected;
  final String? Function(DateTime?)? validator;
  final bool isGlass;
  final Widget? prefixIcon;
  final String dateFormat;
  final bool enabled;

  const CustomDatePicker({
    super.key,
    this.label,
    this.hint,
    this.selectedDate,
    this.firstDate,
    this.lastDate,
    required this.onDateSelected,
    this.validator,
    this.isGlass = true,
    this.prefixIcon,
    this.dateFormat = 'dd MMM yyyy',
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
          const SizedBox(height: 8),
        ],
        GestureDetector(
          onTap: enabled ? () => _showDatePicker(context, isDark) : null,
          child: isGlass
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusL),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: _buildDateField(isDark),
                  ),
                )
              : _buildDateField(isDark),
        ),
      ],
    );
  }

  Widget _buildDateField(bool isDark) {
    return Container(
      height: AppSizes.inputHeight,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
      decoration: isGlass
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
                color: isDark ? AppColors.glassBorder : AppColors.lightDivider,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            )
          : BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
              color: isDark ? AppColors.darkCard : AppColors.lightSurface,
              border: Border.all(
                color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                width: 1,
              ),
            ),
      child: Row(
        children: [
          if (prefixIcon != null) ...[
            prefixIcon!,
            const SizedBox(width: 12),
          ] else ...[
            Icon(
              Icons.calendar_today_rounded,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
              size: 20,
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Text(
              selectedDate != null
                  ? DateFormat(dateFormat).format(selectedDate!)
                  : hint ?? 'Select date',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppSizes.fontM,
                color: selectedDate != null
                    ? (isDark ? AppColors.darkText : AppColors.lightText)
                    : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
              ),
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
          ),
        ],
      ),
    );
  }

  Future<void> _showDatePicker(BuildContext context, bool isDark) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: isDark
                ? const ColorScheme.dark(
                    primary: AppColors.primaryGradientStart,
                    onPrimary: Colors.white,
                    surface: AppColors.darkSurface,
                    onSurface: AppColors.darkText,
                  )
                : const ColorScheme.light(
                    primary: AppColors.primaryGradientStart,
                    onPrimary: Colors.white,
                    surface: AppColors.lightSurface,
                    onSurface: AppColors.lightText,
                  ),
            dialogBackgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      onDateSelected(picked);
    }
  }
}

class CustomTimePicker extends StatelessWidget {
  final String? label;
  final String? hint;
  final TimeOfDay? selectedTime;
  final Function(TimeOfDay) onTimeSelected;
  final bool isGlass;
  final Widget? prefixIcon;
  final bool enabled;
  final bool use24HourFormat;

  const CustomTimePicker({
    super.key,
    this.label,
    this.hint,
    this.selectedTime,
    required this.onTimeSelected,
    this.isGlass = true,
    this.prefixIcon,
    this.enabled = true,
    this.use24HourFormat = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
          const SizedBox(height: 8),
        ],
        GestureDetector(
          onTap: enabled ? () => _showTimePicker(context, isDark) : null,
          child: isGlass
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusL),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: _buildTimeField(isDark),
                  ),
                )
              : _buildTimeField(isDark),
        ),
      ],
    );
  }

  Widget _buildTimeField(bool isDark) {
    return Container(
      height: AppSizes.inputHeight,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
      decoration: isGlass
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
                color: isDark ? AppColors.glassBorder : AppColors.lightDivider,
                width: 1,
              ),
            )
          : BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
              color: isDark ? AppColors.darkCard : AppColors.lightSurface,
              border: Border.all(
                color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                width: 1,
              ),
            ),
      child: Row(
        children: [
          if (prefixIcon != null) ...[
            prefixIcon!,
            const SizedBox(width: 12),
          ] else ...[
            Icon(
              Icons.access_time_rounded,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
              size: 20,
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Text(
              selectedTime != null
                  ? _formatTime(selectedTime!)
                  : hint ?? 'Select time',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppSizes.fontM,
                color: selectedTime != null
                    ? (isDark ? AppColors.darkText : AppColors.lightText)
                    : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
              ),
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
          ),
        ],
      ),
    );
  }

  String _formatTime(TimeOfDay time) {
    if (use24HourFormat) {
      return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    }
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')} $period';
  }

  Future<void> _showTimePicker(BuildContext context, bool isDark) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: isDark
                ? const ColorScheme.dark(
                    primary: AppColors.primaryGradientStart,
                    onPrimary: Colors.white,
                    surface: AppColors.darkSurface,
                    onSurface: AppColors.darkText,
                  )
                : const ColorScheme.light(
                    primary: AppColors.primaryGradientStart,
                    onPrimary: Colors.white,
                    surface: AppColors.lightSurface,
                    onSurface: AppColors.lightText,
                  ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      onTimeSelected(picked);
    }
  }
}
