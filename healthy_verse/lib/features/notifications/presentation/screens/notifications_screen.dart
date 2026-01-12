import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final notifications = [
      NotificationItem(icon: Icons.water_drop_rounded, title: 'Time to hydrate!', message: 'You haven\'t logged water in 2 hours', time: '5 min ago', color: AppColors.waterColor, isRead: false),
      NotificationItem(icon: Icons.directions_walk_rounded, title: 'Great progress!', message: 'You\'ve reached 75% of your daily step goal', time: '1 hour ago', color: AppColors.stepsColor, isRead: false),
      NotificationItem(icon: Icons.emoji_events_rounded, title: 'Achievement Unlocked!', message: 'You completed a 7-day streak!', time: '2 hours ago', color: Colors.amber, isRead: false),
      NotificationItem(icon: Icons.favorite_rounded, title: 'Health Reminder', message: 'Time to log your vitals', time: '3 hours ago', color: AppColors.heartRateColor, isRead: true),
      NotificationItem(icon: Icons.wb_sunny_rounded, title: 'Weather Alert', message: 'High UV index today. Don\'t forget sunscreen!', time: 'Yesterday', color: Colors.orange, isRead: true),
      NotificationItem(icon: Icons.people_rounded, title: 'Social Update', message: 'Sarah liked your progress post', time: 'Yesterday', color: AppColors.primaryGradientStart, isRead: true),
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              CustomAppBar(
                title: AppStrings.notifications,
                actions: [
                  TextButton(
                    onPressed: () {},
                    child: Text(AppStrings.markAllRead, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, color: AppColors.primaryGradientStart)),
                  ),
                ],
              ),
              Expanded(
                child: notifications.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.notifications_off_outlined, size: 80, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                            const SizedBox(height: 16),
                            Text(AppStrings.noNotifications, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(AppSizes.paddingL),
                        itemCount: notifications.length,
                        itemBuilder: (context, index) {
                          final notification = notifications[index];
                          return _buildNotificationItem(notification, isDark).animate().fadeIn(delay: Duration(milliseconds: index * 100), duration: 500.ms);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(NotificationItem notification, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: notification.color.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusL)),
              child: Icon(notification.icon, color: notification.color, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(notification.title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: notification.isRead ? FontWeight.w500 : FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                      ),
                      if (!notification.isRead)
                        Container(width: 8, height: 8, decoration: BoxDecoration(color: AppColors.primaryGradientStart, shape: BoxShape.circle)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(notification.message, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                  const SizedBox(height: 4),
                  Text(notification.time, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationItem {
  final IconData icon;
  final String title;
  final String message;
  final String time;
  final Color color;
  final bool isRead;

  NotificationItem({required this.icon, required this.title, required this.message, required this.time, required this.color, required this.isRead});
}
