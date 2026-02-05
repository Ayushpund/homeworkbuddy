import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import 'package:homework_buddy/features/gamification/presentation/widgets/xp_bar.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../analysis/presentation/screens/analysis_screen.dart';
import '../../../../core/presentation/widgets/theme_animations.dart';
import '../../../map/presentation/screens/map_screen.dart';
import '../../../library/presentation/screens/library_screen.dart';
import '../../../daily_problem/presentation/screens/daily_problem_screen.dart';

class DashboardScreen extends ConsumerWidget {
  final Function(int)? onNavigate;

  const DashboardScreen({super.key, this.onNavigate});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateControllerProvider);

    return Scaffold(
      backgroundColor: appState.selectedTheme == 'ocean'
          ? Color(0xFFE8F4F8)
          : appState.selectedTheme == 'forest'
              ? Color(0xFFF1F8E9)
              : Color(0xFFE0F7FA),
      body: Stack(
        children: [
          // Theme-based animated background
          if (appState.selectedTheme == 'forest')
            const Positioned.fill(child: ForestAnimation()),
          if (appState.selectedTheme == 'ocean')
            const Positioned.fill(child: OceanAnimation()),

          // Default background for default theme
          if (appState.selectedTheme == 'default')
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 300,
              child: Container(
                color: Color(0xFFC8E6C9), // Grass color
              ),
            ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(appState),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        SizedBox(height: 20),
                        _buildMainBuilding(),
                        SizedBox(height: 30),
                        _buildVillageGrid(),
                        SizedBox(height: 30),
                        _buildDailyChallenge(),
                        SizedBox(height: 100), // Spacing for scrolling
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(AppState appState) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        border: Border(bottom: BorderSide(color: Colors.black, width: 2)),
      ),
      child: Row(
        children: [
          // Avatar with optional banner - Show selected avatar
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black, width: 2),
                ),
                child: Center(
                  child: Text(
                    appState.selectedAvatar,
                    style: TextStyle(fontSize: 30),
                  ),
                ),
              ),
              // Banner badge
              if (appState.selectedBanner != 'none')
                Positioned(
                  top: -8,
                  right: -8,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppTheme.getPrimaryColor(appState.selectedTheme),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Text(
                      _getBannerEmojiOnly(appState.selectedBanner),
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: 12),

          // Stats
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("ReadyPlayer1",
                            style:
                                AppTheme.headingStyle.copyWith(fontSize: 16)),
                        Text("Level ${appState.level} • ${appState.xp} XP",
                            style: AppTheme.bodyStyle.copyWith(
                                fontSize: 11, color: AppTheme.stoneGray)),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.monetization_on,
                            color: AppTheme.royalGold, size: 18),
                        Text(" ${appState.coins}",
                            style: AppTheme.bodyStyle.copyWith(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    )
                  ],
                ),
                SizedBox(height: 6),
                XPBar(
                    currentXP: appState.xp, maxXP: 1000, level: appState.level),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainBuilding() {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: () {
          // Navigate to Solve tab
          if (onNavigate != null) {
            onNavigate!(1);
          }
        },
        child: BlockyCard(
          color: AppTheme.emeraldGreen,
          child: Container(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.castle, size: 60, color: Colors.white),
                SizedBox(height: 8),
                Text(
                  "Problem Arena",
                  style: AppTheme.headingStyle
                      .copyWith(fontSize: 22, color: Colors.white),
                ),
                SizedBox(height: 4),
                Text(
                  "Solve problems & earn XP",
                  style: AppTheme.bodyStyle
                      .copyWith(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVillageGrid() {
    return Builder(
      builder: (context) => GridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1,
        children: [
          _buildVillageItem(
              context, "Analysis", Icons.analytics, AppTheme.skyBlue, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AnalysisScreen(),
              ),
            );
          }),
          _buildVillageItem(context, "Map", Icons.map, Colors.orangeAccent, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MapScreen(),
              ),
            );
          }),
          _buildVillageItem(context, "Library", Icons.book, Colors.purpleAccent,
              () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const LibraryScreen(),
              ),
            );
          }),
          _buildVillageItem(
              context, "Daily Problem", Icons.calendar_today, Colors.pinkAccent,
              () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DailyProblemScreen(),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildVillageItem(BuildContext context, String title, IconData icon,
      Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: BlockyCard(
        color: color,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.white),
            SizedBox(height: 12),
            Text(
              title,
              style: AppTheme.headingStyle.copyWith(
                fontSize: 18,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyChallenge() {
    return BlockyCard(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.emoji_events, color: AppTheme.royalGold, size: 28),
                SizedBox(width: 12),
                Text("Daily Quest",
                    style: AppTheme.headingStyle.copyWith(fontSize: 18)),
              ],
            ),
            SizedBox(height: 12),
            Text("Solve 2 problems today", style: AppTheme.bodyStyle),
            SizedBox(height: 8),
            LinearProgressIndicator(
              value: 0.5,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation(AppTheme.emeraldGreen),
              minHeight: 8,
            ),
            SizedBox(height: 8),
            Text("1/2 completed",
                style: AppTheme.bodyStyle.copyWith(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  String _getBannerEmojiOnly(String bannerId) {
    switch (bannerId) {
      case 'star':
        return '🌟';
      case 'fire':
        return '🔥';
      case 'lightning':
        return '⚡';
      case 'target':
        return '🎯';
      default:
        return '';
    }
  }
}
