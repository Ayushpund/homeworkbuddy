import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/presentation/widgets/theme_animations.dart';

class LeaderboardScreen extends ConsumerWidget {
  const LeaderboardScreen({super.key});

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
            child: Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.emoji_events,
                            color: AppTheme.royalGold,
                            size: 32,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Leaderboard',
                            style: AppTheme.headingStyleWithColor(
                                    AppTheme.getPrimaryColor(
                                        appState.selectedTheme))
                                .copyWith(fontSize: 28),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Top performers this week',
                        style: AppTheme.bodyStyleWithColor(AppTheme.stoneGray),
                      ),
                    ],
                  ),
                ),

                // Top 3 Podium
                _buildPodium(appState),
                SizedBox(height: 20),

                // Rest of the leaderboard
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        _buildLeaderboardItem(
                            4, 'MathWizard', '🧙', 850, false, appState),
                        SizedBox(height: 8),
                        _buildLeaderboardItem(5, 'ReadyPlayer1',
                            appState.selectedAvatar, 450, true, appState),
                        SizedBox(height: 8),
                        _buildLeaderboardItem(
                            6, 'CodeNinja', '🥷', 420, false, appState),
                        SizedBox(height: 8),
                        _buildLeaderboardItem(
                            7, 'BrainMaster', '🧠', 380, false, appState),
                        SizedBox(height: 8),
                        _buildLeaderboardItem(
                            8, 'QuizQueen', '👑', 350, false, appState),
                        SizedBox(height: 8),
                        _buildLeaderboardItem(
                            9, 'StudyKing', '🤴', 320, false, appState),
                        SizedBox(height: 8),
                        _buildLeaderboardItem(
                            10, 'GeekGenius', '🤓', 300, false, appState),
                        SizedBox(height: 20),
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

  Widget _buildPodium(AppState appState) {
    return Container(
      height: 195,
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2nd Place
          Expanded(
            child: _buildPodiumPlace(
              rank: 2,
              name: 'AlgebraAce',
              avatar: '🦸',
              xp: 1200,
              height: 103,
              color: Colors.grey.shade400,
              appState: appState,
            ),
          ),
          SizedBox(width: 8),
          // 1st Place
          Expanded(
            child: _buildPodiumPlace(
              rank: 1,
              name: 'ProProblem',
              avatar: '🏆',
              xp: 1500,
              height: 133,
              color: AppTheme.royalGold,
              appState: appState,
            ),
          ),
          SizedBox(width: 8),
          // 3rd Place
          Expanded(
            child: _buildPodiumPlace(
              rank: 3,
              name: 'CalcChamp',
              avatar: '🦄',
              xp: 950,
              height: 83,
              color: Color(0xFFCD7F32),
              appState: appState,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumPlace({
    required int rank,
    required String name,
    required String avatar,
    required int xp,
    required double height,
    required Color color,
    required AppState appState,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Avatar
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Center(
            child: Text(avatar, style: TextStyle(fontSize: 22)),
          ),
        ),
        SizedBox(height: 1),
        // Name
        Text(
          name,
          style: AppTheme.bodyStyle
              .copyWith(fontSize: 9, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 1),
        // Podium
        Container(
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            border: Border.all(color: Colors.black, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                offset: Offset(3, 3),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '#$rank',
                style: AppTheme.headingStyle.copyWith(
                  fontSize: 32,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '$xp XP',
                style: AppTheme.bodyStyle.copyWith(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardItem(
    int rank,
    String name,
    String avatar,
    int xp,
    bool isCurrentUser,
    AppState appState,
  ) {
    return BlockyCard(
      color: isCurrentUser
          ? AppTheme.getPrimaryColor(appState.selectedTheme).withOpacity(0.2)
          : Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            // Rank
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isCurrentUser
                    ? AppTheme.getPrimaryColor(appState.selectedTheme)
                    : AppTheme.stoneGray.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isCurrentUser
                      ? AppTheme.getPrimaryColor(appState.selectedTheme)
                      : AppTheme.stoneGray,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  '#$rank',
                  style: AppTheme.headingStyle.copyWith(
                    fontSize: 14,
                    color: isCurrentUser ? Colors.white : AppTheme.textDark,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12),
            // Avatar
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Center(
                child: Text(avatar, style: TextStyle(fontSize: 24)),
              ),
            ),
            SizedBox(width: 12),
            // Name
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTheme.headingStyle.copyWith(
                      fontSize: 16,
                      color: AppTheme.textDark,
                    ),
                  ),
                  if (isCurrentUser)
                    Text(
                      'You',
                      style: AppTheme.bodyStyle.copyWith(
                        fontSize: 12,
                        color: AppTheme.getPrimaryColor(appState.selectedTheme),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
            ),
            // XP
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.royalGold.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.royalGold, width: 2),
              ),
              child: Row(
                children: [
                  Icon(Icons.star, color: AppTheme.royalGold, size: 16),
                  SizedBox(width: 4),
                  Text(
                    '$xp',
                    style: AppTheme.bodyStyle.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
