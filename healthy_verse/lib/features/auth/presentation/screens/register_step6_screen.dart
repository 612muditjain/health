import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';

class RegisterStep6Screen extends StatefulWidget {
  const RegisterStep6Screen({super.key});

  @override
  State<RegisterStep6Screen> createState() => _RegisterStep6ScreenState();
}

class _RegisterStep6ScreenState extends State<RegisterStep6Screen> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  String _countryCode = '+91';
  bool _otpSent = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _sendOTP() async {
    final error = Validators.validatePhone(_phoneController.text, countryCode: _countryCode);
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isLoading = false;
      _otpSent = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP sent successfully!')),
    );
  }

  void _verifyOTP() {
    if (_otpController.text.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 6-digit OTP')),
      );
      return;
    }

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    Navigator.pushNamed(
      context,
      AppRoutes.registerStep7,
      arguments: {...?args, 'phone': '$_countryCode${_phoneController.text}'},
    );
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
              const CustomAppBar(title: AppStrings.createAccount),
              _buildProgressIndicator(6, 8, isDark),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Step 6 of 8',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontS,
                          color: AppColors.primaryGradientStart,
                          fontWeight: FontWeight.w600,
                        ),
                      ).animate().fadeIn(duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        _otpSent ? 'Verify your number' : 'What\'s your phone number?',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontXXL,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                      ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        _otpSent
                            ? 'Enter the 6-digit code sent to $_countryCode ${_phoneController.text}'
                            : 'We\'ll send you a verification code',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontM,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 30),

                      // Phone Icon
                      Center(
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            gradient: AppColors.accentGradient,
                            borderRadius: BorderRadius.circular(35),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accentGradientStart.withOpacity(0.4),
                                blurRadius: 25,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Icon(
                            _otpSent ? Icons.sms_rounded : Icons.phone_android_rounded,
                            size: 60,
                            color: Colors.white,
                          ),
                        ).animate().scale(
                          begin: const Offset(0.5, 0.5),
                          end: const Offset(1, 1),
                          duration: 600.ms,
                          curve: Curves.elasticOut,
                        ),
                      ),
                      const SizedBox(height: 40),

                      if (!_otpSent) ...[
                        // Phone Input
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Country Code
                            GlassCard(
                              width: 100,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _countryCode,
                                  isExpanded: true,
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                                  ),
                                  items: ['+91', '+1', '+44', '+61', '+86'].map((code) {
                                    return DropdownMenuItem(
                                      value: code,
                                      child: Text(
                                        code,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: AppSizes.fontM,
                                          color: isDark ? AppColors.darkText : AppColors.lightText,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (value) => setState(() => _countryCode = value!),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: CustomTextField(
                                hint: 'Phone number',
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                prefixIcon: Icon(
                                  Icons.phone_rounded,
                                  color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                                ),
                              ),
                            ),
                          ],
                        ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                        const SizedBox(height: 40),
                        CustomButton(
                          text: 'Send OTP',
                          onPressed: _sendOTP,
                          isLoading: _isLoading,
                        ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                      ] else ...[
                        // OTP Input
                        Center(
                          child: PinCodeTextField(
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
                          ),
                        ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                        const SizedBox(height: 20),
                        Center(
                          child: TextButton(
                            onPressed: _sendOTP,
                            child: Text(
                              'Resend OTP',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: AppSizes.fontM,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryGradientStart,
                              ),
                            ),
                          ),
                        ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                        const SizedBox(height: 20),
                        CustomButton(
                          text: 'Verify & Continue',
                          onPressed: _verifyOTP,
                          icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                          iconAfterText: true,
                        ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                        const SizedBox(height: 16),
                        Center(
                          child: TextButton(
                            onPressed: () => setState(() => _otpSent = false),
                            child: Text(
                              'Change phone number',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: AppSizes.fontS,
                                color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                              ),
                            ),
                          ),
                        ).animate().fadeIn(delay: 600.ms, duration: 500.ms),
                      ],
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

  Widget _buildProgressIndicator(int current, int total, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXXL, vertical: AppSizes.paddingM),
      child: Row(
        children: List.generate(total, (index) {
          final isCompleted = index < current;
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: index < total - 1 ? 4 : 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                gradient: isCompleted ? AppColors.primaryGradient : null,
                color: isCompleted ? null : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
              ),
            ),
          );
        }),
      ),
    );
  }
}
