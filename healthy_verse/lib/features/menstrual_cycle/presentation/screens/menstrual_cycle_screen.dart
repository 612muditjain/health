import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../shared/widgets/widgets.dart';

class MenstrualCycleScreen extends StatefulWidget {
  const MenstrualCycleScreen({super.key});

  @override
  State<MenstrualCycleScreen> createState() => _MenstrualCycleScreenState();
}

class _MenstrualCycleScreenState extends State<MenstrualCycleScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final Set<DateTime> _periodDays = {};
  final Set<DateTime> _fertileDays = {};

  @override
  void initState() {
    super.initState();
    // Sample data
    final now = DateTime.now();
    for (int i = 0; i < 5; i++) {
      _periodDays.add(now.subtract(Duration(days: 20 + i)));
    }
    for (int i = 0; i < 5; i++) {
      _fertileDays.add(now.subtract(Duration(days: 8 + i)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: isDark ? AppColors.darkBackgroundGradient : AppColors.lightBackgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: CustomAppBar(
                  title: AppStrings.menstrualCycle,
                  actions: [
                    IconButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.logPeriod),
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(AppSizes.radiusM)),
                        child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingL),
                  child: Column(
                    children: [
                      // Calendar
                      GlassCard(
                        child: TableCalendar(
                          firstDay: DateTime.utc(2020, 1, 1),
                          lastDay: DateTime.utc(2030, 12, 31),
                          focusedDay: _focusedDay,
                          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                          onDaySelected: (selectedDay, focusedDay) {
                            setState(() {
                              _selectedDay = selectedDay;
                              _focusedDay = focusedDay;
                            });
                          },
                          calendarStyle: CalendarStyle(
                            todayDecoration: BoxDecoration(color: AppColors.primaryGradientStart.withOpacity(0.3), shape: BoxShape.circle),
                            selectedDecoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                            defaultTextStyle: TextStyle(fontFamily: 'Poppins', color: isDark ? AppColors.darkText : AppColors.lightText),
                            weekendTextStyle: TextStyle(fontFamily: 'Poppins', color: isDark ? AppColors.darkText : AppColors.lightText),
                          ),
                          headerStyle: HeaderStyle(
                            formatButtonVisible: false,
                            titleCentered: true,
                            titleTextStyle: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontL, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText),
                            leftChevronIcon: Icon(Icons.chevron_left_rounded, color: isDark ? AppColors.darkText : AppColors.lightText),
                            rightChevronIcon: Icon(Icons.chevron_right_rounded, color: isDark ? AppColors.darkText : AppColors.lightText),
                          ),
                          calendarBuilders: CalendarBuilders(
                            defaultBuilder: (context, day, focusedDay) {
                              if (_periodDays.any((d) => isSameDay(d, day))) {
                                return Container(
                                  margin: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(color: Colors.pink.withOpacity(0.3), shape: BoxShape.circle),
                                  child: Center(child: Text('${day.day}', style: const TextStyle(fontFamily: 'Poppins', color: Colors.pink))),
                                );
                              }
                              if (_fertileDays.any((d) => isSameDay(d, day))) {
                                return Container(
                                  margin: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(color: Colors.green.withOpacity(0.3), shape: BoxShape.circle),
                                  child: Center(child: Text('${day.day}', style: const TextStyle(fontFamily: 'Poppins', color: Colors.green))),
                                );
                              }
                              return null;
                            },
                          ),
                        ),
                      ).animate().fadeIn(duration: 500.ms),

                      const SizedBox(height: 20),

                      // Legend
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildLegend('Period', Colors.pink),
                          const SizedBox(width: 24),
                          _buildLegend('Fertile', Colors.green),
                          const SizedBox(width: 24),
                          _buildLegend('Ovulation', Colors.purple),
                        ],
                      ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

                      const SizedBox(height: 20),

                      // Stats
                      Row(
                        children: [
                          Expanded(child: _buildStatCard('Cycle Length', '28 days', Icons.loop_rounded, Colors.pink, isDark)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStatCard('Period Length', '5 days', Icons.water_drop_rounded, Colors.red, isDark)),
                        ],
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(child: _buildStatCard('Next Period', 'In 8 days', Icons.calendar_today_rounded, Colors.pink, isDark)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStatCard('Ovulation', 'In 14 days', Icons.egg_rounded, Colors.purple, isDark)),
                        ],
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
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

  Widget _buildLegend(String label, Color color) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS)),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color, bool isDark) {
    return GlassCard(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(AppSizes.radiusM)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontXS, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)),
                Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: AppSizes.fontM, fontWeight: FontWeight.w600, color: isDark ? AppColors.darkText : AppColors.lightText)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
