class XPCalculator {
  static const int baseXP = 50;
  static const int bonusCorrection = 20;
  static const int bonusHandwritten = 10;

  /// Calculates XP gained from a problem attempt
  int calculateXP({
    required bool isFirstAttempt,
    required bool isHandwritten,
    required bool wasCorrection,
    int streakMultiplier = 1,
  }) {
    int total = baseXP;

    // Encouragement logic: We give XP even for attempts, but more for corrections/success
    if (!isFirstAttempt) {
      total = (total * 0.5)
          .round(); // Less XP for subsequent tries on same problem
    }

    if (wasCorrection) {
      total += bonusCorrection; // Big reward for identifying/fixing mistakes
    }

    if (isHandwritten) {
      total += bonusHandwritten; // Encourage writing
    }

    return total * streakMultiplier;
  }

  /// Calculates strict level boundary
  /// Formula: Level N requires N * 100 * 1.2 XP (exponential-ish curve)
  int xpRequiredForNextLevel(int currentLevel) {
    return (currentLevel * 100 * 1.5).round();
  }
}
