import 'package:equatable/equatable.dart';

class UserStats extends Equatable {
  final int level;
  final int currentXP;
  final int maxXpForLevel;
  final int coins;
  final int streakDays;

  const UserStats({
    this.level = 1,
    this.currentXP = 0,
    this.maxXpForLevel = 100,
    this.coins = 0,
    this.streakDays = 0,
  });

  UserStats copyWith({
    int? level,
    int? currentXP,
    int? maxXpForLevel,
    int? coins,
    int? streakDays,
  }) {
    return UserStats(
      level: level ?? this.level,
      currentXP: currentXP ?? this.currentXP,
      maxXpForLevel: maxXpForLevel ?? this.maxXpForLevel,
      coins: coins ?? this.coins,
      streakDays: streakDays ?? this.streakDays,
    );
  }

  @override
  List<Object> get props => [
    level,
    currentXP,
    maxXpForLevel,
    coins,
    streakDays,
  ];
}
