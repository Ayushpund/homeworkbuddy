import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/presentation/widgets/theme_animations.dart';

class RewardsScreen extends ConsumerWidget {
  const RewardsScreen({super.key});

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
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    'Rewards Shop',
                    style: AppTheme.headingStyleWithColor(
                            AppTheme.getPrimaryColor(appState.selectedTheme))
                        .copyWith(fontSize: 28),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.monetization_on, color: AppTheme.royalGold),
                      SizedBox(width: 8),
                      Text(
                        '${appState.coins} Coins Available',
                        style: AppTheme.bodyStyleWithColor(AppTheme.stoneGray)
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),

                  // Avatars section
                  Text(
                    'Avatars',
                    style: AppTheme.headingStyleWithColor(
                            AppTheme.getPrimaryColor(appState.selectedTheme))
                        .copyWith(fontSize: 20),
                  ),
                  SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      _buildAvatarItem(context, ref, '🤖', 0, appState),
                      _buildAvatarItem(context, ref, '🦸', 100, appState),
                      _buildAvatarItem(context, ref, '🧙', 150, appState),
                      _buildAvatarItem(context, ref, '🦄', 200, appState),
                      _buildAvatarItem(context, ref, '🐉', 250, appState),
                      _buildAvatarItem(context, ref, '👑', 300, appState),
                    ],
                  ),

                  SizedBox(height: 30),

                  // Banners section
                  Text(
                    'Banners',
                    style: AppTheme.headingStyleWithColor(
                            AppTheme.getPrimaryColor(appState.selectedTheme))
                        .copyWith(fontSize: 20),
                  ),
                  SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.5,
                    children: [
                      _buildBannerItem(
                          context, ref, '🌟 Star', 'star', 80, appState),
                      _buildBannerItem(
                          context, ref, '🔥 Fire', 'fire', 100, appState),
                      _buildBannerItem(context, ref, '⚡ Lightning', 'lightning',
                          120, appState),
                      _buildBannerItem(
                          context, ref, '🎯 Target', 'target', 150, appState),
                    ],
                  ),

                  SizedBox(height: 30),

                  // Themes section
                  Text(
                    'Themes',
                    style: AppTheme.headingStyleWithColor(
                            AppTheme.getPrimaryColor(appState.selectedTheme))
                        .copyWith(fontSize: 20),
                  ),
                  SizedBox(height: 16),
                  _buildThemeCard(context, ref, 'Ocean Theme', 'ocean', 150,
                      Icons.water, appState),
                  SizedBox(height: 12),
                  _buildThemeCard(context, ref, 'Forest Theme', 'forest', 150,
                      Icons.forest, appState),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarItem(BuildContext context, WidgetRef ref, String emoji,
      int price, AppState appState) {
    final bool owned = appState.ownedAvatars.contains(emoji);
    final bool isSelected = appState.selectedAvatar == emoji;
    final controller = ref.read(appStateControllerProvider.notifier);

    return GestureDetector(
      onTap: () {
        if (owned) {
          controller.selectAvatar(emoji);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Avatar selected!')),
          );
        } else if (appState.coins >= price) {
          controller.purchaseAvatar(emoji, price);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Avatar purchased and equipped!')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Not enough coins!')),
          );
        }
      },
      child: BlockyCard(
        color: isSelected
            ? AppTheme.getPrimaryColor(appState.selectedTheme)
            : (owned ? AppTheme.emeraldGreen : Colors.white),
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              emoji,
              style: TextStyle(fontSize: 30),
            ),
            SizedBox(height: 2),
            if (!owned)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.monetization_on,
                    size: 12,
                    color: AppTheme.royalGold,
                  ),
                  SizedBox(width: 2),
                  Text(
                    '$price',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),
                ],
              ),
            if (owned && isSelected)
              Padding(
                padding: EdgeInsets.only(top: 2),
                child: Text(
                  'Active',
                  style: TextStyle(
                    fontSize: 9,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            if (owned && !isSelected)
              Padding(
                padding: EdgeInsets.only(top: 2),
                child: Text(
                  'Owned',
                  style: TextStyle(
                    fontSize: 9,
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

  Widget _buildBannerItem(BuildContext context, WidgetRef ref, String name,
      String bannerId, int price, AppState appState) {
    final bool owned = appState.ownedBanners.contains(bannerId);
    final bool isSelected = appState.selectedBanner == bannerId;
    final controller = ref.read(appStateControllerProvider.notifier);

    return GestureDetector(
      onTap: () {
        if (owned) {
          controller.selectBanner(bannerId);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Banner selected!')),
          );
        } else if (appState.coins >= price) {
          controller.purchaseBanner(bannerId, price);
          controller.selectBanner(bannerId);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Banner purchased and equipped!')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Not enough coins!')),
          );
        }
      },
      child: BlockyCard(
        color: isSelected
            ? AppTheme.getPrimaryColor(appState.selectedTheme)
            : (owned ? AppTheme.emeraldGreen : Colors.white),
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: (isSelected || owned) ? Colors.white : AppTheme.textDark,
              ),
            ),
            SizedBox(height: 4),
            if (!owned)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.monetization_on,
                    size: 14,
                    color: AppTheme.royalGold,
                  ),
                  SizedBox(width: 4),
                  Text(
                    '$price',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),
                ],
              ),
            if (owned && isSelected)
              Text(
                'Active',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (owned && !isSelected)
              Text(
                'Owned',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeCard(BuildContext context, WidgetRef ref, String name,
      String themeId, int price, IconData icon, AppState appState) {
    final bool owned = appState.ownedThemes.contains(themeId);
    final bool isActive = appState.selectedTheme == themeId;
    final controller = ref.read(appStateControllerProvider.notifier);

    return GestureDetector(
      onTap: () {
        if (owned) {
          controller.selectTheme(themeId);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Theme applied!')),
          );
        } else if (appState.coins >= price) {
          controller.purchaseTheme(themeId, price);
          controller.selectTheme(themeId);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Theme purchased and applied!')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Not enough coins!')),
          );
        }
      },
      child: BlockyCard(
        color: isActive
            ? AppTheme.getPrimaryColor(appState.selectedTheme)
            : (owned ? AppTheme.emeraldGreen : Colors.white),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (isActive || owned)
                      ? Colors.white.withOpacity(0.2)
                      : AppTheme.skyBlue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: (isActive || owned) ? Colors.white : AppTheme.skyBlue,
                  size: 30,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTheme.headingStyleWithColor((isActive || owned)
                              ? Colors.white
                              : AppTheme.textDark)
                          .copyWith(fontSize: 16),
                    ),
                    if (!owned)
                      Row(
                        children: [
                          Icon(Icons.monetization_on,
                              size: 14, color: AppTheme.royalGold),
                          SizedBox(width: 4),
                          Text(
                            '$price coins',
                            style:
                                AppTheme.bodyStyleWithColor(AppTheme.stoneGray)
                                    .copyWith(fontSize: 14),
                          ),
                        ],
                      ),
                    if (owned && isActive)
                      Text(
                        'Active',
                        style: AppTheme.bodyStyleWithColor(
                                Colors.white.withOpacity(0.8))
                            .copyWith(fontSize: 14),
                      ),
                    if (owned && !isActive)
                      Text(
                        'Tap to activate',
                        style: AppTheme.bodyStyleWithColor(
                                Colors.white.withOpacity(0.8))
                            .copyWith(fontSize: 14),
                      ),
                  ],
                ),
              ),
              if (isActive)
                Icon(Icons.check_circle, color: Colors.white)
              else if (owned)
                Icon(Icons.check, color: Colors.white)
              else
                Icon(Icons.arrow_forward_ios, color: AppTheme.stoneGray),
            ],
          ),
        ),
      ),
    );
  }
}
