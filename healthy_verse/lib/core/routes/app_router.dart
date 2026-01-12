import 'package:flutter/material.dart';
import 'app_routes.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/register_step2_screen.dart';
import '../../features/auth/presentation/screens/register_step3_screen.dart';
import '../../features/auth/presentation/screens/register_step4_screen.dart';
import '../../features/auth/presentation/screens/register_step5_screen.dart';
import '../../features/auth/presentation/screens/register_step6_screen.dart';
import '../../features/auth/presentation/screens/register_step7_screen.dart';
import '../../features/auth/presentation/screens/register_step8_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/verify_otp_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/dashboard/presentation/screens/main_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/body_metrics/presentation/screens/body_metrics_screen.dart';
import '../../features/body_metrics/presentation/screens/add_weight_screen.dart';
import '../../features/vitals/presentation/screens/vitals_screen.dart';
import '../../features/vitals/presentation/screens/add_vitals_screen.dart';
import '../../features/hydration/presentation/screens/hydration_screen.dart';
import '../../features/hydration/presentation/screens/add_water_screen.dart';
import '../../features/steps/presentation/screens/steps_screen.dart';
import '../../features/menstrual_cycle/presentation/screens/menstrual_cycle_screen.dart';
import '../../features/menstrual_cycle/presentation/screens/log_period_screen.dart';
import '../../features/weather/presentation/screens/weather_screen.dart';
import '../../features/social/presentation/screens/social_screen.dart';
import '../../features/chatbot/presentation/screens/chatbot_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/settings/presentation/screens/change_password_screen.dart';
import '../../features/settings/presentation/screens/privacy_policy_screen.dart';
import '../../features/settings/presentation/screens/help_support_screen.dart';
import '../../features/settings/presentation/screens/feedback_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Auth Routes
      case AppRoutes.splash:
        return _buildRoute(const SplashScreen(), settings);
      case AppRoutes.onboarding:
        return _buildRoute(const OnboardingScreen(), settings);
      case AppRoutes.login:
        return _buildRoute(const LoginScreen(), settings);
      case AppRoutes.register:
        return _buildRoute(const RegisterScreen(), settings);
      case AppRoutes.registerStep2:
        return _buildRoute(const RegisterStep2Screen(), settings);
      case AppRoutes.registerStep3:
        return _buildRoute(const RegisterStep3Screen(), settings);
      case AppRoutes.registerStep4:
        return _buildRoute(const RegisterStep4Screen(), settings);
      case AppRoutes.registerStep5:
        return _buildRoute(const RegisterStep5Screen(), settings);
      case AppRoutes.registerStep6:
        return _buildRoute(const RegisterStep6Screen(), settings);
      case AppRoutes.registerStep7:
        return _buildRoute(const RegisterStep7Screen(), settings);
      case AppRoutes.registerStep8:
        return _buildRoute(const RegisterStep8Screen(), settings);
      case AppRoutes.forgotPassword:
        return _buildRoute(const ForgotPasswordScreen(), settings);
      case AppRoutes.verifyOTP:
        final email = settings.arguments as String?;
        return _buildRoute(VerifyOTPScreen(email: email ?? ''), settings);
      case AppRoutes.resetPassword:
        return _buildRoute(const ResetPasswordScreen(), settings);

      // Main Routes
      case AppRoutes.main:
        return _buildRoute(const MainScreen(), settings);
      case AppRoutes.dashboard:
        return _buildRoute(const DashboardScreen(), settings);

      // Drawer Pages
      case AppRoutes.bodyMetrics:
        return _buildRoute(const BodyMetricsScreen(), settings);
      case AppRoutes.addWeight:
        return _buildRoute(const AddWeightScreen(), settings);
      case AppRoutes.vitals:
        return _buildRoute(const VitalsScreen(), settings);
      case AppRoutes.addVitals:
        return _buildRoute(const AddVitalsScreen(), settings);
      case AppRoutes.hydration:
        return _buildRoute(const HydrationScreen(), settings);
      case AppRoutes.addWater:
        return _buildRoute(const AddWaterScreen(), settings);
      case AppRoutes.steps:
        return _buildRoute(const StepsScreen(), settings);
      case AppRoutes.menstrualCycle:
        return _buildRoute(const MenstrualCycleScreen(), settings);
      case AppRoutes.logPeriod:
        return _buildRoute(const LogPeriodScreen(), settings);

      // Additional Features
      case AppRoutes.weather:
        return _buildRoute(const WeatherScreen(), settings);
      case AppRoutes.social:
        return _buildRoute(const SocialScreen(), settings);
      case AppRoutes.chatbot:
        return _buildRoute(const ChatbotScreen(), settings);

      // Other Pages
      case AppRoutes.notifications:
        return _buildRoute(const NotificationsScreen(), settings);
      case AppRoutes.profile:
        return _buildRoute(const ProfileScreen(), settings);
      case AppRoutes.editProfile:
        return _buildRoute(const EditProfileScreen(), settings);
      case AppRoutes.settings:
        return _buildRoute(const SettingsScreen(), settings);
      case AppRoutes.changePassword:
        return _buildRoute(const ChangePasswordScreen(), settings);
      case AppRoutes.privacyPolicy:
        return _buildRoute(const PrivacyPolicyScreen(), settings);
      case AppRoutes.helpSupport:
        return _buildRoute(const HelpSupportScreen(), settings);
      case AppRoutes.feedback:
        return _buildRoute(const FeedbackScreen(), settings);

      default:
        return _buildRoute(
          Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
          settings,
        );
    }
  }

  static PageRouteBuilder _buildRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        var offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
