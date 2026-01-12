import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../shared/widgets/widgets.dart';

class VerifyOTPScreen extends StatefulWidget {
  final String email;
  
  const VerifyOTPScreen({super.key, required this.email});

  @override
  State<VerifyOTPScreen> createState() => _VerifyOTPScreenState();
}

class _VerifyOTPScreenState extends State<VerifyOTPScreen> {
  final _otpController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verifyOTP() async {
    if (_otpController.text.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 6-digit OTP')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);

    if (mounted) {
      Navigator.pushNamed(context, AppRoutes.resetPassword);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: AppStrings.verifyOTP),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      
                      Center(
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            gradient: AppColors.secondaryGradient,
                            borderRadius: BorderRadius.circular(35),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.secondaryGradientStart.withOpacity(0.4),
                                blurRadius: 25,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.mark_email_read_rounded, size: 60, color: Colors.white),
                        ).animate().scale(
                          begin: const Offset(0.5, 0.5),
                          end: const Offset(1, 1),
                          duration: 600.ms,
                          curve: Curves.elasticOut,
                        ),
                      ),
                      
                      const SizedBox(height: 40),
                      
                      Text(
                        'Verify your email',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontXXL,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      
                      const SizedBox(height: 8),
                      
                      Text(
                        'Enter the 6-digit code sent to ${widget.email}',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontM,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        ),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      
                      const SizedBox(height: 40),
                      
                      PinCodeTextField(
                        appContext: context,
                        length: 6,
                        controller: _otpController,
                        keyboardType: TextInputType.number,
                        animationType: AnimationType.fade,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(AppSizes.radiusL),
                          fieldHeight: 56,
                          fieldWidth: 48,
                          activeFillColor: isDark ? AppColors.darkCard : AppColors.lightSurface,
                          inactiveFillColor: isDark ? AppColors.darkCard : AppColors.lightSurface,
                          selectedFillColor: isDark ? AppColors.darkCard : AppColors.lightSurface,
                          activeColor: AppColors.primaryGradientStart,
                          inactiveColor: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                          selectedColor: AppColors.primaryGradientStart,
                        ),
                        enableActiveFill: true,
                        textStyle: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontXXL,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                        onChanged: (value) {},
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                      
                      const SizedBox(height: 20),
                      
                      Center(
                        child: TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('OTP resent successfully!')),
                            );
                          },
                          child: Text(
                            AppStrings.resendCode,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: AppSizes.fontM,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryGradientStart,
                            ),
                          ),
                        ),
                      ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                      
                      const SizedBox(height: 40),
                      
                      CustomButton(
                        text: 'Verify',
                        onPressed: _verifyOTP,
                        isLoading: _isLoading,
                      ).animate().fadeIn(delay: 600.ms, duration: 500.ms),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
