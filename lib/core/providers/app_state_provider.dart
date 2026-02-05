import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/material.dart';

part 'app_state_provider.g.dart';

@riverpod
class AppStateController extends _$AppStateController {
  @override
  AppState build() {
    return const AppState();
  }

  void selectAvatar(String emoji) {
    state = state.copyWith(selectedAvatar: emoji);
  }

  void purchaseAvatar(String emoji, int price) {
    if (state.coins >= price && !state.ownedAvatars.contains(emoji)) {
      state = state.copyWith(
        coins: state.coins - price,
        ownedAvatars: [...state.ownedAvatars, emoji],
        selectedAvatar: emoji, // Auto-select purchased avatar
      );
    }
  }

  void purchaseTheme(String themeName, int price) {
    if (state.coins >= price && !state.ownedThemes.contains(themeName)) {
      state = state.copyWith(
        coins: state.coins - price,
        ownedThemes: [...state.ownedThemes, themeName],
      );
    }
  }

  void selectTheme(String themeName) {
    if (state.ownedThemes.contains(themeName)) {
      state = state.copyWith(selectedTheme: themeName);
    }
  }

  void addCoins(int amount) {
    state = state.copyWith(coins: state.coins + amount);
  }

  void addXP(int amount) {
    state = state.copyWith(xp: state.xp + amount);
  }

  void purchaseBanner(String bannerName, int price) {
    if (state.coins >= price && !state.ownedBanners.contains(bannerName)) {
      state = state.copyWith(
        coins: state.coins - price,
        ownedBanners: [...state.ownedBanners, bannerName],
      );
    }
  }

  void selectBanner(String bannerName) {
    if (state.ownedBanners.contains(bannerName)) {
      state = state.copyWith(selectedBanner: bannerName);
    }
  }
}

class AppState {
  final String selectedAvatar;
  final List<String> ownedAvatars;
  final String selectedTheme;
  final List<String> ownedThemes;
  final String selectedBanner;
  final List<String> ownedBanners;
  final int coins;
  final int xp;
  final int level;

  const AppState({
    this.selectedAvatar = '🤖',
    this.ownedAvatars = const ['🤖'],
    this.selectedTheme = 'default',
    this.ownedThemes = const ['default'],
    this.selectedBanner = 'none',
    this.ownedBanners = const [],
    this.coins = 1000,
    this.xp = 450,
    this.level = 5,
  });

  AppState copyWith({
    String? selectedAvatar,
    List<String>? ownedAvatars,
    String? selectedTheme,
    List<String>? ownedThemes,
    String? selectedBanner,
    List<String>? ownedBanners,
    int? coins,
    int? xp,
    int? level,
  }) {
    return AppState(
      selectedAvatar: selectedAvatar ?? this.selectedAvatar,
      ownedAvatars: ownedAvatars ?? this.ownedAvatars,
      selectedTheme: selectedTheme ?? this.selectedTheme,
      ownedThemes: ownedThemes ?? this.ownedThemes,
      selectedBanner: selectedBanner ?? this.selectedBanner,
      ownedBanners: ownedBanners ?? this.ownedBanners,
      coins: coins ?? this.coins,
      xp: xp ?? this.xp,
      level: level ?? this.level,
    );
  }
}
