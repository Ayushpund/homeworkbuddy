import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class GameBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const GameBottomNav({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100, // Increased height to accommodate floating button
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // Background bar
          Container(
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.black, width: 3),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildNavItem(
                  icon: Icons.castle,
                  label: 'Village',
                  index: 0,
                  color: AppTheme.emeraldGreen,
                ),
                _buildNavItem(
                  icon: Icons.psychology,
                  label: 'Solve',
                  index: 1,
                  color: AppTheme.skyBlue,
                ),
                // Spacer for center button
                SizedBox(width: 70),
                _buildNavItem(
                  icon: Icons.shopping_bag,
                  label: 'Rewards',
                  index: 3,
                  color: Colors.purpleAccent,
                ),
                _buildNavItem(
                  icon: Icons.person,
                  label: 'Profile',
                  index: 4,
                  color: Colors.deepPurple,
                ),
              ],
            ),
          ),
          // Floating Center Button
          Positioned(
            top: 10,
            child: _buildCenterNavItem(
              icon: Icons.emoji_events,
              label: 'Leaderboard',
              index: 2,
              color: AppTheme.royalGold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterNavItem({
    required IconData icon,
    required String label,
    required int index,
    required Color color,
  }) {
    final bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Bubble container
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? color : color.withOpacity(0.95),
              border: Border.all(
                color: Colors.black,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: Offset(0, 4),
                  blurRadius: 8,
                ),
                BoxShadow(
                  color: Colors.black,
                  offset: Offset(3, 3),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 26,
            ),
          ),
          SizedBox(height: 3),
          // Label
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: isSelected ? color : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border:
                  isSelected ? Border.all(color: Colors.black, width: 2) : null,
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : AppTheme.stoneGray,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required Color color,
  }) {
    final bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with game-style container
            Container(
              padding: EdgeInsets.all(isSelected ? 6 : 5),
              decoration: BoxDecoration(
                color: isSelected ? color : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? Colors.black : Colors.transparent,
                  width: 2,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: Colors.black,
                          offset: Offset(2, 2),
                          blurRadius: 0,
                        )
                      ]
                    : [],
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : AppTheme.stoneGray,
                size: 22,
              ),
            ),
            SizedBox(height: 3),
            // Label
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? color : AppTheme.stoneGray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
