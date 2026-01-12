import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController(text: 'John Doe');
  final _emailController = TextEditingController(text: 'john@example.com');
  final _phoneController = TextEditingController(text: '+91 9876543210');
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text(AppStrings.profileUpdated)));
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
              const CustomAppBar(title: AppStrings.editProfile),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.paddingXXL),
                  child: Column(
                    children: [
                      // Profile Photo
                      Stack(
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(shape: BoxShape.circle, gradient: AppColors.primaryGradient, boxShadow: [BoxShadow(color: AppColors.primaryGradientStart.withOpacity(0.4), blurRadius: 25, offset: const Offset(0, 12))]),
                            child: const Icon(Icons.person_rounded, size: 60, color: Colors.white),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightSurface, shape: BoxShape.circle, border: Border.all(color: AppColors.primaryGradientStart, width: 2)),
                              child: const Icon(Icons.camera_alt_rounded, color: AppColors.primaryGradientStart, size: 20),
                            ),
                          ),
                        ],
                      ).animate().scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),
                      const SizedBox(height: 40),

                      CustomTextField(label: AppStrings.fullName, hint: 'Enter your name', controller: _nameController, prefixIcon: Icon(Icons.person_outline_rounded, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 20),
                      CustomTextField(label: AppStrings.email, hint: 'Enter your email', controller: _emailController, keyboardType: TextInputType.emailAddress, prefixIcon: Icon(Icons.email_outlined, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      const SizedBox(height: 20),
                      CustomTextField(label: AppStrings.phoneNumber, hint: 'Enter your phone', controller: _phoneController, keyboardType: TextInputType.phone, prefixIcon: Icon(Icons.phone_outlined, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                      const SizedBox(height: 40),

                      CustomButton(text: 'Save Changes', onPressed: _saveProfile, isLoading: _isLoading).animate().fadeIn(delay: 500.ms, duration: 500.ms),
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
