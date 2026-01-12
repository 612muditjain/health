import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password changed successfully!')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(title: AppStrings.changePassword),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: AppColors.primaryGradientStart.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 10))]),
                          child: const Icon(Icons.lock_rounded, size: 50, color: Colors.white),
                        ).animate().scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),
                        const SizedBox(height: 40),
                        CustomTextField(label: 'Current Password', hint: 'Enter current password', controller: _currentPasswordController, obscureText: true, validator: (v) => v?.isEmpty ?? true ? 'Required' : null, prefixIcon: Icon(Icons.lock_outline_rounded, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                        const SizedBox(height: 20),
                        CustomTextField(label: AppStrings.newPassword, hint: 'Enter new password', controller: _newPasswordController, obscureText: true, validator: Validators.validatePassword, prefixIcon: Icon(Icons.lock_outline_rounded, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                        const SizedBox(height: 20),
                        CustomTextField(label: AppStrings.confirmPassword, hint: 'Confirm new password', controller: _confirmPasswordController, obscureText: true, validator: (v) => Validators.validateConfirmPassword(v, _newPasswordController.text), prefixIcon: Icon(Icons.lock_outline_rounded, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                        const SizedBox(height: 40),
                        CustomButton(text: 'Change Password', onPressed: _changePassword, isLoading: _isLoading).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                      ],
                    ),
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
