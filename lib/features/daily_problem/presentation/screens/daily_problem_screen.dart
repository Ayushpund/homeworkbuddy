import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/presentation/widgets/theme_animations.dart';

class DailyProblemScreen extends ConsumerWidget {
  const DailyProblemScreen({super.key});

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
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.arrow_back,
                            color: AppTheme.getPrimaryColor(
                                appState.selectedTheme)),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.calendar_today,
                          color:
                              AppTheme.getPrimaryColor(appState.selectedTheme),
                          size: 28),
                      SizedBox(width: 12),
                      Text(
                        'Daily Problem',
                        style: AppTheme.headingStyleWithColor(
                                AppTheme.getPrimaryColor(
                                    appState.selectedTheme))
                            .copyWith(fontSize: 24),
                      ),
                    ],
                  ),
                ),

                // Daily problem content
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Streak card
                        BlockyCard(
                          color: AppTheme.royalGold,
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Row(
                              children: [
                                Text('🔥', style: TextStyle(fontSize: 48)),
                                SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '7 Day Streak!',
                                        style: AppTheme.headingStyle.copyWith(
                                          fontSize: 20,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        'Keep it going!',
                                        style: AppTheme.bodyStyle.copyWith(
                                          fontSize: 14,
                                          color: Colors.white.withOpacity(0.9),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        // Today's problem
                        Text(
                          'Today\'s Challenge',
                          style: AppTheme.headingStyleWithColor(
                                  AppTheme.getPrimaryColor(
                                      appState.selectedTheme))
                              .copyWith(fontSize: 20),
                        ),
                        SizedBox(height: 16),
                        BlockyCard(
                          color: Colors.white,
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: AppTheme.emeraldGreen,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: Colors.black, width: 2),
                                      ),
                                      child: Text(
                                        'Medium',
                                        style: AppTheme.bodyStyle.copyWith(
                                          fontSize: 12,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Spacer(),
                                    Icon(Icons.star,
                                        color: AppTheme.royalGold, size: 20),
                                    SizedBox(width: 4),
                                    Text(
                                      '+50 XP',
                                      style: AppTheme.bodyStyle.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.royalGold,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Solve for x:',
                                  style: AppTheme.headingStyle
                                      .copyWith(fontSize: 16),
                                ),
                                SizedBox(height: 12),
                                Center(
                                  child: Text(
                                    '2x + 5 = 15',
                                    style: AppTheme.headingStyle.copyWith(
                                      fontSize: 28,
                                      color: AppTheme.getPrimaryColor(
                                          appState.selectedTheme),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20),
                                Text(
                                  'Choose your answer:',
                                  style:
                                      AppTheme.bodyStyle.copyWith(fontSize: 14),
                                ),
                                SizedBox(height: 12),
                                _buildAnswerOption('A', 'x = 5'),
                                SizedBox(height: 8),
                                _buildAnswerOption('B', 'x = 10'),
                                SizedBox(height: 8),
                                _buildAnswerOption('C', 'x = 7.5'),
                                SizedBox(height: 8),
                                _buildAnswerOption('D', 'x = 20'),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        // Previous problems
                        Text(
                          'Previous Challenges',
                          style: AppTheme.headingStyleWithColor(
                                  AppTheme.getPrimaryColor(
                                      appState.selectedTheme))
                              .copyWith(fontSize: 20),
                        ),
                        SizedBox(height: 16),
                        _buildPreviousProblem(
                            'Yesterday', 'Quadratic Equation', true),
                        SizedBox(height: 12),
                        _buildPreviousProblem(
                            '2 days ago', 'Linear Function', true),
                        SizedBox(height: 12),
                        _buildPreviousProblem(
                            '3 days ago', 'Geometry Problem', false),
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

  Widget _buildAnswerOption(String letter, String answer) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.stoneGray, width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppTheme.skyBlue.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.skyBlue, width: 2),
            ),
            child: Center(
              child: Text(
                letter,
                style: AppTheme.headingStyle.copyWith(
                  fontSize: 16,
                  color: AppTheme.skyBlue,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Text(
            answer,
            style: AppTheme.bodyStyle.copyWith(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviousProblem(String date, String title, bool completed) {
    return BlockyCard(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              completed ? Icons.check_circle : Icons.cancel,
              color: completed ? AppTheme.emeraldGreen : Colors.redAccent,
              size: 32,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.headingStyle.copyWith(fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    date,
                    style: AppTheme.bodyStyle.copyWith(
                      fontSize: 12,
                      color: AppTheme.stoneGray,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              completed ? '+50 XP' : 'Missed',
              style: AppTheme.bodyStyle.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: completed ? AppTheme.emeraldGreen : Colors.redAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
