import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/widgets.dart';

class SocialScreen extends StatefulWidget {
  const SocialScreen({super.key});

  @override
  State<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends State<SocialScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      child: Column(
        children: [
          const CustomAppBar(title: AppStrings.community, showBackButton: false),
          
          // Tab Bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightSurface,
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(AppSizes.radiusL)),
              labelColor: Colors.white,
              unselectedLabelColor: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
              labelStyle: const TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600),
              unselectedLabelStyle: const TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM),
              tabs: const [Tab(text: 'Feed'), Tab(text: 'Challenges'), Tab(text: 'Leaderboard')],
            ),
          ).animate().fadeIn(duration: 500.ms),

          const SizedBox(height: 16),

          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildFeedTab(isDark),
                _buildChallengesTab(isDark),
                _buildLeaderboardTab(isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedTab(bool isDark) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.paddingL),
      children: [
        _buildPostCard(
          userName: 'Sarah Johnson',
          userAvatar: null,
          time: '2 hours ago',
          content: 'Just completed my 10,000 steps goal for the 7th day in a row! 🎉 Feeling amazing!',
          likes: 45,
          comments: 12,
          achievement: '7-Day Streak',
          isDark: isDark,
        ).animate().fadeIn(duration: 500.ms),
        const SizedBox(height: 16),
        _buildPostCard(
          userName: 'Mike Chen',
          userAvatar: null,
          time: '4 hours ago',
          content: 'Lost 5kg this month by staying consistent with my water intake and daily walks. You can do it too! 💪',
          likes: 128,
          comments: 34,
          achievement: 'Weight Loss Champion',
          isDark: isDark,
        ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
        const SizedBox(height: 16),
        _buildPostCard(
          userName: 'Emma Wilson',
          userAvatar: null,
          time: '6 hours ago',
          content: 'Morning yoga + 8 glasses of water = Perfect start to the day! ☀️',
          likes: 67,
          comments: 8,
          achievement: null,
          isDark: isDark,
        ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
      ],
    );
  }

  Widget _buildPostCard({
    required String userName,
    String? userAvatar,
    required String time,
    required String content,
    required int likes,
    required int comments,
    String? achievement,
    required bool isDark,
  }) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primaryGradientStart.withOpacity(0.2),
                child: Text(userName[0], style: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: AppColors.primaryGradientStart)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userName, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                    Text(time, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                  ],
                ),
              ),
              if (achievement != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(AppSizes.radiusCircular)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 12),
                      const SizedBox(width: 4),
                      Text(achievement, style: const TextStyle(fontFamily: 'Poppins', fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(content, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, color: isDark ? AppColors.darkText : AppColors.lightText, height: 1.5)),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildActionButton(Icons.favorite_border_rounded, '$likes', AppColors.heartRateColor, isDark),
              const SizedBox(width: 24),
              _buildActionButton(Icons.chat_bubble_outline_rounded, '$comments', AppColors.primaryGradientStart, isDark),
              const Spacer(),
              Icon(Icons.share_outlined, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String count, Color color, bool isDark) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 4),
        Text(count, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
      ],
    );
  }

  Widget _buildChallengesTab(bool isDark) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.paddingL),
      children: [
        _buildChallengeCard('30-Day Step Challenge', 'Walk 10,000 steps daily for 30 days', 15, 30, 1250, AppColors.stepsColor, isDark).animate().fadeIn(duration: 500.ms),
        const SizedBox(height: 16),
        _buildChallengeCard('Hydration Hero', 'Drink 3L water daily for 2 weeks', 8, 14, 890, AppColors.waterColor, isDark).animate().fadeIn(delay: 100.ms, duration: 500.ms),
        const SizedBox(height: 16),
        _buildChallengeCard('Weight Loss Journey', 'Lose 5kg in 2 months', 45, 60, 456, AppColors.weightColor, isDark).animate().fadeIn(delay: 200.ms, duration: 500.ms),
      ],
    );
  }

  Widget _buildChallengeCard(String title, String description, int progress, int total, int participants, Color color, bool isDark) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusL)),
                child: Icon(Icons.emoji_events_rounded, color: color, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
                    Text(description, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Progress', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                        Text('$progress/$total days', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, fontWeight: FontWeight.w600, color: color)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progress / total,
                      backgroundColor: color.withOpacity(0.2),
                      valueColor: AlwaysStoppedAnimation(color),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Column(
                children: [
                  Text('$participants', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.bold, color: isDark ? AppColors.darkText : AppColors.lightText)),
                  Text('joined', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardTab(bool isDark) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.paddingL),
      children: [
        _buildLeaderboardItem(1, 'Alex Thompson', 125000, true, isDark).animate().fadeIn(duration: 500.ms),
        _buildLeaderboardItem(2, 'Jessica Lee', 118500, false, isDark).animate().fadeIn(delay: 100.ms, duration: 500.ms),
        _buildLeaderboardItem(3, 'David Kim', 112000, false, isDark).animate().fadeIn(delay: 200.ms, duration: 500.ms),
        _buildLeaderboardItem(4, 'You', 98500, false, isDark, isCurrentUser: true).animate().fadeIn(delay: 300.ms, duration: 500.ms),
        _buildLeaderboardItem(5, 'Maria Garcia', 95000, false, isDark).animate().fadeIn(delay: 400.ms, duration: 500.ms),
        _buildLeaderboardItem(6, 'James Wilson', 92000, false, isDark).animate().fadeIn(delay: 500.ms, duration: 500.ms),
      ],
    );
  }

  Widget _buildLeaderboardItem(int rank, String name, int steps, bool isTop, bool isDark, {bool isCurrentUser = false}) {
    Color rankColor;
    if (rank == 1) rankColor = Colors.amber;
    else if (rank == 2) rankColor = Colors.grey;
    else if (rank == 3) rankColor = Colors.brown;
    else rankColor = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(AppSizes.paddingL),
      decoration: BoxDecoration(
        gradient: isCurrentUser ? AppColors.primaryGradient : null,
        color: isCurrentUser ? null : (isDark ? AppColors.darkCard : AppColors.lightSurface),
        borderRadius: BorderRadius.circular(AppSizes.radiusXL),
        border: isTop ? Border.all(color: Colors.amber, width: 2) : null,
        boxShadow: isCurrentUser ? [BoxShadow(color: AppColors.primaryGradientStart.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))] : null,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isCurrentUser ? Colors.white.withOpacity(0.2) : rankColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(AppSizes.radiusM),
            ),
            child: Center(
              child: rank <= 3
                  ? Icon(Icons.emoji_events_rounded, color: isCurrentUser ? Colors.white : rankColor, size: 20)
                  : Text('#$rank', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontS, fontWeight: FontWeight.bold, color: isCurrentUser ? Colors.white : rankColor)),
            ),
          ),
          const SizedBox(width: 12),
          CircleAvatar(
            radius: 20,
            backgroundColor: isCurrentUser ? Colors.white.withOpacity(0.2) : AppColors.primaryGradientStart.withOpacity(0.2),
            child: Text(name[0], style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: isCurrentUser ? Colors.white : AppColors.primaryGradientStart)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(name, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isCurrentUser ? Colors.white : (isDark ? AppColors.darkText : AppColors.lightText))),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${(steps / 1000).toStringAsFixed(1)}k', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.bold, color: isCurrentUser ? Colors.white : AppColors.stepsColor)),
              Text('steps', style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isCurrentUser ? Colors.white.withOpacity(0.8) : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary))),
            ],
          ),
        ],
      ),
    );
  }
}
