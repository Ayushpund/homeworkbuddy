import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/presentation/widgets/theme_animations.dart';

class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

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
                      Icon(Icons.map,
                          color:
                              AppTheme.getPrimaryColor(appState.selectedTheme),
                          size: 28),
                      SizedBox(width: 12),
                      Text(
                        'Learning Map',
                        style: AppTheme.headingStyleWithColor(
                                AppTheme.getPrimaryColor(
                                    appState.selectedTheme))
                            .copyWith(fontSize: 24),
                      ),
                    ],
                  ),
                ),

                // Map content
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildMapNode('Algebra Basics', '✓ Completed',
                            AppTheme.emeraldGreen, true),
                        _buildConnector(),
                        _buildMapNode('Linear Equations', 'In Progress',
                            AppTheme.skyBlue, false),
                        _buildConnector(),
                        _buildMapNode('Quadratic Equations', '🔒 Locked',
                            AppTheme.stoneGray, false),
                        _buildConnector(),
                        _buildMapNode('Functions', '🔒 Locked',
                            AppTheme.stoneGray, false),
                        _buildConnector(),
                        _buildMapNode(
                            'Calculus', '🔒 Locked', AppTheme.stoneGray, false),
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

  Widget _buildMapNode(
      String title, String status, Color color, bool isCompleted) {
    return BlockyCard(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Center(
                child: Icon(
                  isCompleted ? Icons.check : Icons.lock,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.headingStyle.copyWith(fontSize: 18),
                  ),
                  SizedBox(height: 4),
                  Text(
                    status,
                    style:
                        AppTheme.bodyStyle.copyWith(fontSize: 14, color: color),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: AppTheme.stoneGray),
          ],
        ),
      ),
    );
  }

  Widget _buildConnector() {
    return Container(
      width: 3,
      height: 30,
      margin: EdgeInsets.only(left: 45),
      decoration: BoxDecoration(
        color: AppTheme.stoneGray,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
