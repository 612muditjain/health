import 'package:flutter/material.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../shared/widgets/widgets.dart';
import 'dashboard_screen.dart';
import '../../../weather/presentation/screens/weather_screen.dart';
import '../../../social/presentation/screens/social_screen.dart';
import '../../../chatbot/presentation/screens/chatbot_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  Map<String, dynamic>? _userData;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const WeatherScreen(),
    const SocialScreen(),
    const ChatbotScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final storage = await LocalStorageService.getInstance();
    setState(() => _userData = storage.userData);
  }

  void _onNavTap(int index) {
    setState(() => _currentIndex = index);
  }

  Future<void> _logout() async {
    final storage = await LocalStorageService.getInstance();
    await storage.logout();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      key: _scaffoldKey,
      extendBody: true,
      drawer: CustomDrawer(
        userName: _userData?['name'] ?? 'User',
        userEmail: _userData?['email'] ?? 'user@example.com',
        userAvatar: _userData?['profilePhoto'],
        onProfileTap: () => Navigator.pushNamed(context, AppRoutes.profile),
        onLogout: _logout,
        menuItems: [
          DrawerMenuItem(
            icon: Icons.dashboard_rounded,
            title: AppStrings.dashboard,
            isSelected: true,
            onTap: () => _onNavTap(0),
          ),
          DrawerMenuItem(
            icon: Icons.monitor_weight_rounded,
            title: AppStrings.bodyMetrics,
            onTap: () => Navigator.pushNamed(context, AppRoutes.bodyMetrics),
          ),
          DrawerMenuItem(
            icon: Icons.favorite_rounded,
            title: AppStrings.vitals,
            onTap: () => Navigator.pushNamed(context, AppRoutes.vitals),
          ),
          DrawerMenuItem(
            icon: Icons.water_drop_rounded,
            title: AppStrings.hydration,
            onTap: () => Navigator.pushNamed(context, AppRoutes.hydration),
          ),
          DrawerMenuItem(
            icon: Icons.directions_walk_rounded,
            title: AppStrings.steps,
            onTap: () => Navigator.pushNamed(context, AppRoutes.steps),
          ),
          DrawerMenuItem(
            icon: Icons.calendar_month_rounded,
            title: AppStrings.menstrualCycle,
            onTap: () => Navigator.pushNamed(context, AppRoutes.menstrualCycle),
          ),
          const DrawerMenuItem(
            icon: Icons.notifications_rounded,
            title: AppStrings.notifications_,
            badge: '3',
          ),
          DrawerMenuItem(
            icon: Icons.settings_rounded,
            title: AppStrings.settings,
            onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient,
        ),
        child: _screens[_currentIndex],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
        items: const [
          BottomNavItem(
            icon: Icons.dashboard_outlined,
            activeIcon: Icons.dashboard_rounded,
            label: 'Home',
          ),
          BottomNavItem(
            icon: Icons.cloud_outlined,
            activeIcon: Icons.cloud_rounded,
            label: 'Weather',
          ),
          BottomNavItem(
            icon: Icons.people_outline_rounded,
            activeIcon: Icons.people_rounded,
            label: 'Social',
          ),
          BottomNavItem(
            icon: Icons.smart_toy_outlined,
            activeIcon: Icons.smart_toy_rounded,
            label: 'AI Chat',
          ),
        ],
      ),
    );
  }
}
