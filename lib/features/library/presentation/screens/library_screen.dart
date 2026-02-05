import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/presentation/widgets/theme_animations.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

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
                      Icon(Icons.book,
                          color:
                              AppTheme.getPrimaryColor(appState.selectedTheme),
                          size: 28),
                      SizedBox(width: 12),
                      Text(
                        'Library',
                        style: AppTheme.headingStyleWithColor(
                                AppTheme.getPrimaryColor(
                                    appState.selectedTheme))
                            .copyWith(fontSize: 24),
                      ),
                    ],
                  ),
                ),

                // Library content
                Expanded(
                  child: GridView.count(
                    padding: EdgeInsets.all(20),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                    children: [
                      _buildBookCard('Algebra Guide', '📐',
                          AppTheme.emeraldGreen, '15 Chapters'),
                      _buildBookCard('Geometry Basics', '📏', AppTheme.skyBlue,
                          '12 Chapters'),
                      _buildBookCard('Calculus 101', '📊', Colors.purpleAccent,
                          '20 Chapters'),
                      _buildBookCard('Statistics', '📈', AppTheme.royalGold,
                          '10 Chapters'),
                      _buildBookCard('Trigonometry', '📐', Colors.orangeAccent,
                          '14 Chapters'),
                      _buildBookCard('Number Theory', '🔢', Colors.pinkAccent,
                          '8 Chapters'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookCard(
      String title, String emoji, Color color, String chapters) {
    return BlockyCard(
      color: color,
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              emoji,
              style: TextStyle(fontSize: 32),
            ),
            SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTheme.headingStyle.copyWith(
                fontSize: 14,
                color: Colors.white,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                chapters,
                style: AppTheme.bodyStyle.copyWith(
                  fontSize: 11,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
