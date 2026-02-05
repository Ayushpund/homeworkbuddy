import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/presentation/widgets/theme_animations.dart';

class AnalysisScreen extends ConsumerWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateControllerProvider);

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(appState.selectedTheme),
      body: Stack(
        children: [
          // Theme-based animated background
          if (appState.selectedTheme == 'forest')
            const Positioned.fill(child: ForestAnimation()),
          if (appState.selectedTheme == 'ocean')
            const Positioned.fill(child: OceanAnimation()),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    'Performance Analysis',
                    style: AppTheme.headingStyleWithColor(
                            AppTheme.getPrimaryColor(appState.selectedTheme))
                        .copyWith(fontSize: 28),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Track your learning journey',
                    style: AppTheme.bodyStyleWithColor(AppTheme.stoneGray),
                  ),
                  SizedBox(height: 30),

                  // Overall Stats
                  _buildOverallStats(appState),
                  SizedBox(height: 30),

                  // Subject Performance - Pie Chart
                  _buildSubjectPerformance(appState),
                  SizedBox(height: 30),

                  // Weekly Progress - Line Chart
                  _buildWeeklyProgress(appState),
                  SizedBox(height: 30),

                  // Problem Difficulty - Bar Chart
                  _buildDifficultyBreakdown(appState),
                  SizedBox(height: 30),

                  // Recent Achievements
                  _buildRecentAchievements(appState),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverallStats(AppState appState) {
    return Row(
      children: [
        Expanded(
          child: BlockyCard(
            color: AppTheme.emeraldGreen,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.emoji_events, color: Colors.white, size: 32),
                  SizedBox(height: 8),
                  Text(
                    '${appState.level}',
                    style: AppTheme.headingStyle
                        .copyWith(fontSize: 24, color: Colors.white),
                  ),
                  Text(
                    'Level',
                    style: AppTheme.bodyStyle
                        .copyWith(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: BlockyCard(
            color: AppTheme.royalGold,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.star, color: Colors.white, size: 32),
                  SizedBox(height: 8),
                  Text(
                    '${appState.xp}',
                    style: AppTheme.headingStyle
                        .copyWith(fontSize: 24, color: Colors.white),
                  ),
                  Text(
                    'Total XP',
                    style: AppTheme.bodyStyle
                        .copyWith(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: BlockyCard(
            color: AppTheme.skyBlue,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.check_circle, color: Colors.white, size: 32),
                  SizedBox(height: 8),
                  Text(
                    '42',
                    style: AppTheme.headingStyle
                        .copyWith(fontSize: 24, color: Colors.white),
                  ),
                  Text(
                    'Solved',
                    style: AppTheme.bodyStyle
                        .copyWith(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectPerformance(AppState appState) {
    return BlockyCard(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.pie_chart,
                    color: AppTheme.getPrimaryColor(appState.selectedTheme)),
                SizedBox(width: 8),
                Text(
                  'Math Performance',
                  style: AppTheme.headingStyle.copyWith(fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 50,
                  sections: [
                    PieChartSectionData(
                      color: AppTheme.emeraldGreen,
                      value: 35,
                      title: '35%',
                      radius: 60,
                      titleStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    PieChartSectionData(
                      color: AppTheme.skyBlue,
                      value: 25,
                      title: '25%',
                      radius: 60,
                      titleStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    PieChartSectionData(
                      color: AppTheme.royalGold,
                      value: 20,
                      title: '20%',
                      radius: 60,
                      titleStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    PieChartSectionData(
                      color: Colors.purpleAccent,
                      value: 20,
                      title: '20%',
                      radius: 60,
                      titleStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _buildLegendItem('Algebra', AppTheme.emeraldGreen),
                _buildLegendItem('Geometry', AppTheme.skyBlue),
                _buildLegendItem('Calculus', AppTheme.royalGold),
                _buildLegendItem('Statistics', Colors.purpleAccent),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.black, width: 1),
          ),
        ),
        SizedBox(width: 6),
        Text(label, style: AppTheme.bodyStyle.copyWith(fontSize: 14)),
      ],
    );
  }

  Widget _buildWeeklyProgress(AppState appState) {
    return BlockyCard(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.trending_up,
                    color: AppTheme.getPrimaryColor(appState.selectedTheme)),
                SizedBox(width: 8),
                Text(
                  'Weekly Progress',
                  style: AppTheme.headingStyle.copyWith(fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true, drawVerticalLine: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(fontSize: 12),
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = [
                            'Mon',
                            'Tue',
                            'Wed',
                            'Thu',
                            'Fri',
                            'Sat',
                            'Sun'
                          ];
                          if (value.toInt() >= 0 &&
                              value.toInt() < days.length) {
                            return Text(
                              days[value.toInt()],
                              style: TextStyle(fontSize: 12),
                            );
                          }
                          return Text('');
                        },
                      ),
                    ),
                    rightTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        FlSpot(0, 3),
                        FlSpot(1, 5),
                        FlSpot(2, 4),
                        FlSpot(3, 7),
                        FlSpot(4, 6),
                        FlSpot(5, 8),
                        FlSpot(6, 9),
                      ],
                      isCurved: true,
                      color: AppTheme.emeraldGreen,
                      barWidth: 4,
                      dotData: FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppTheme.emeraldGreen.withOpacity(0.2),
                      ),
                    ),
                  ],
                  minY: 0,
                  maxY: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDifficultyBreakdown(AppState appState) {
    return BlockyCard(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bar_chart,
                    color: AppTheme.getPrimaryColor(appState.selectedTheme)),
                SizedBox(width: 8),
                Text(
                  'Problem Difficulty',
                  style: AppTheme.headingStyle.copyWith(fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  gridData: FlGridData(show: true, drawVerticalLine: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(fontSize: 12),
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const labels = ['Easy', 'Medium', 'Hard'];
                          if (value.toInt() >= 0 &&
                              value.toInt() < labels.length) {
                            return Text(
                              labels[value.toInt()],
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold),
                            );
                          }
                          return Text('');
                        },
                      ),
                    ),
                    rightTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  barGroups: [
                    BarChartGroupData(
                      x: 0,
                      barRods: [
                        BarChartRodData(
                          toY: 15,
                          color: AppTheme.emeraldGreen,
                          width: 40,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 1,
                      barRods: [
                        BarChartRodData(
                          toY: 20,
                          color: AppTheme.royalGold,
                          width: 40,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 2,
                      barRods: [
                        BarChartRodData(
                          toY: 7,
                          color: Colors.redAccent,
                          width: 40,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                  ],
                  maxY: 25,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentAchievements(AppState appState) {
    return BlockyCard(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.military_tech, color: AppTheme.royalGold),
                SizedBox(width: 8),
                Text(
                  'Recent Achievements',
                  style: AppTheme.headingStyle.copyWith(fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildAchievementItem(
                '🏆', 'Math Master', 'Solved 10 algebra problems'),
            SizedBox(height: 12),
            _buildAchievementItem('🔥', 'Hot Streak', '5 days in a row'),
            SizedBox(height: 12),
            _buildAchievementItem(
                '⚡', 'Speed Demon', 'Solved 5 problems in 10 minutes'),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementItem(String emoji, String title, String description) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.emeraldGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: AppTheme.emeraldGreen.withOpacity(0.3), width: 2),
      ),
      child: Row(
        children: [
          Text(emoji, style: TextStyle(fontSize: 32)),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.headingStyle.copyWith(fontSize: 16),
                ),
                Text(
                  description,
                  style: AppTheme.bodyStyle
                      .copyWith(fontSize: 12, color: AppTheme.stoneGray),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
