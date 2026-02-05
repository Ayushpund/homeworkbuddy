import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homework_buddy/features/gamification/presentation/widgets/xp_bar.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../../../../core/providers/app_state_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateControllerProvider);
    final primaryColor = AppTheme.getPrimaryColor(appState.selectedTheme);

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(appState.selectedTheme),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: 20),

              // Profile header
              BlockyCard(
                color: primaryColor,
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Banner display - show selected banner if any
                      if (appState.selectedBanner != 'none')
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          margin: EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3), width: 2),
                          ),
                          child: Text(
                            _getBannerEmoji(appState.selectedBanner),
                            style: TextStyle(fontSize: 32),
                          ),
                        ),

                      // Avatar - Display selected emoji
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.black, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            appState.selectedAvatar,
                            style: TextStyle(fontSize: 50),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'ReadyPlayer1',
                        style: AppTheme.headingStyleWithColor(Colors.white)
                            .copyWith(fontSize: 24),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Level ${appState.level} • ${appState.xp} XP',
                        style: AppTheme.bodyStyleWithColor(
                                Colors.white.withOpacity(0.9))
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Grade 8 • Math Explorer',
                        style: AppTheme.bodyStyleWithColor(
                            Colors.white.withOpacity(0.8)),
                      ),
                      SizedBox(height: 20),
                      XPBar(
                          currentXP: appState.xp,
                          maxXP: 1000,
                          level: appState.level),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Stats grid
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard('15', 'Problems\nSolved',
                        Icons.check_circle, AppTheme.emeraldGreen),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard('7', 'Day\nStreak',
                        Icons.local_fire_department, Colors.orangeAccent),
                  ),
                ],
              ),

              SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                        '450', 'Total\nXP', Icons.star, AppTheme.royalGold),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard('150', 'Coins', Icons.monetization_on,
                        AppTheme.royalGold),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Settings options
              _buildSettingItem('Edit Profile', Icons.edit),
              SizedBox(height: 12),
              _buildSettingItem('Achievements', Icons.emoji_events),
              SizedBox(height: 12),
              _buildSettingItem('Learning Stats', Icons.bar_chart),
              SizedBox(height: 12),
              _buildSettingItem('Settings', Icons.settings),
              SizedBox(height: 12),
              _buildSettingItem('Help & Support', Icons.help),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String value, String label, IconData icon, Color color) {
    return BlockyCard(
      color: Colors.white,
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          SizedBox(height: 8),
          Text(
            value,
            style: AppTheme.headingStyle.copyWith(
              fontSize: 24,
              color: AppTheme.textDark,
            ),
          ),
          SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTheme.bodyStyle.copyWith(
              fontSize: 12,
              color: AppTheme.stoneGray,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(String title, IconData icon) {
    return BlockyCard(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.skyBlue),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: AppTheme.headingStyle.copyWith(
                  fontSize: 16,
                  color: AppTheme.textDark,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: AppTheme.stoneGray, size: 16),
          ],
        ),
      ),
    );
  }

  String _getBannerEmoji(String bannerId) {
    switch (bannerId) {
      case 'star':
        return '🌟 Star';
      case 'fire':
        return '🔥 Fire';
      case 'lightning':
        return '⚡ Lightning';
      case 'target':
        return '🎯 Target';
      default:
        return '';
    }
  }
}
