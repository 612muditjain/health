import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

enum ButtonType { primary, secondary, outline, text, glass }

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final bool isLoading;
  final bool isDisabled;
  final double? width;
  final double? height;
  final Widget? icon;
  final bool iconAfterText;
  final LinearGradient? gradient;
  final Color? backgroundColor;
  final Color? textColor;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final double fontSize;
  final FontWeight fontWeight;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.isLoading = false,
    this.isDisabled = false,
    this.width,
    this.height,
    this.icon,
    this.iconAfterText = false,
    this.gradient,
    this.backgroundColor,
    this.textColor,
    this.borderRadius = AppSizes.radiusL,
    this.padding,
    this.fontSize = AppSizes.fontL,
    this.fontWeight = FontWeight.w600,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTapDown: widget.isDisabled || widget.isLoading
          ? null
          : (_) => _controller.forward(),
      onTapUp: widget.isDisabled || widget.isLoading
          ? null
          : (_) => _controller.reverse(),
      onTapCancel: widget.isDisabled || widget.isLoading
          ? null
          : () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: _buildButton(isDark),
      ),
    );
  }

  Widget _buildButton(bool isDark) {
    switch (widget.type) {
      case ButtonType.primary:
        return _buildPrimaryButton(isDark);
      case ButtonType.secondary:
        return _buildSecondaryButton(isDark);
      case ButtonType.outline:
        return _buildOutlineButton(isDark);
      case ButtonType.text:
        return _buildTextButton(isDark);
      case ButtonType.glass:
        return _buildGlassButton(isDark);
    }
  }

  Widget _buildPrimaryButton(bool isDark) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? AppSizes.buttonHeightL,
      decoration: BoxDecoration(
        gradient: widget.isDisabled
            ? LinearGradient(
                colors: [Colors.grey.shade400, Colors.grey.shade500],
              )
            : widget.gradient ?? AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        boxShadow: widget.isDisabled
            ? null
            : [
                BoxShadow(
                  color: AppColors.primaryGradientStart.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.isDisabled || widget.isLoading ? null : widget.onPressed,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: _buildButtonContent(Colors.white),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(bool isDark) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? AppSizes.buttonHeightL,
      decoration: BoxDecoration(
        gradient: widget.isDisabled
            ? LinearGradient(
                colors: [Colors.grey.shade400, Colors.grey.shade500],
              )
            : AppColors.secondaryGradient,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        boxShadow: widget.isDisabled
            ? null
            : [
                BoxShadow(
                  color: AppColors.secondaryGradientStart.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.isDisabled || widget.isLoading ? null : widget.onPressed,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: _buildButtonContent(Colors.white),
        ),
      ),
    );
  }

  Widget _buildOutlineButton(bool isDark) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? AppSizes.buttonHeightL,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: widget.isDisabled
              ? Colors.grey.shade400
              : AppColors.primaryGradientStart,
          width: 2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.isDisabled || widget.isLoading ? null : widget.onPressed,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: _buildButtonContent(
            widget.isDisabled
                ? Colors.grey.shade400
                : AppColors.primaryGradientStart,
          ),
        ),
      ),
    );
  }

  Widget _buildTextButton(bool isDark) {
    return SizedBox(
      width: widget.width,
      height: widget.height ?? AppSizes.buttonHeightM,
      child: TextButton(
        onPressed: widget.isDisabled || widget.isLoading ? null : widget.onPressed,
        style: TextButton.styleFrom(
          padding: widget.padding,
        ),
        child: _buildButtonContent(
          widget.isDisabled
              ? Colors.grey.shade400
              : widget.textColor ?? AppColors.primaryGradientStart,
        ),
      ),
    );
  }

  Widget _buildGlassButton(bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: widget.width ?? double.infinity,
          height: widget.height ?? AppSizes.buttonHeightL,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.white.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.isDisabled || widget.isLoading ? null : widget.onPressed,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: _buildButtonContent(
                widget.textColor ?? Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButtonContent(Color color) {
    if (widget.isLoading) {
      return Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      );
    }

    final textWidget = Text(
      widget.text,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: widget.fontSize,
        fontWeight: widget.fontWeight,
        color: widget.textColor ?? color,
      ),
    );

    if (widget.icon == null) {
      return Center(child: textWidget);
    }

    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: widget.iconAfterText
            ? [
                textWidget,
                const SizedBox(width: 8),
                widget.icon!,
              ]
            : [
                widget.icon!,
                const SizedBox(width: 8),
                textWidget,
              ],
      ),
    );
  }
}
