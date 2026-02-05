# HomeworkBuddy: App Architecture & Design Document

## 1. App Architecture: Clean Architecture + Riverpod
We will follow a strict **Clean Architecture** (Feature-First) approach to ensure scalability, testability, and separation of concerns.

### **Layers Overview**
1.  **Presentation Layer (UI)**
    *   **Widgets**: Dumb UI components (stateless mostly).
    *   **Controllers/Notifiers**: State management (Riverpod Providers).
    *   **State**: Immutable state classes (Freezed/Equatable).
2.  **Domain Layer (Business Logic) [Pure Dart - No Flutter]**
    *   **Entities**: Core business objects (e.g., `Problem`, `UserStats`).
    *   **Repositories (Interfaces)**: Contracts for data operations.
    *   **UseCases**: Specific business actions (e.g., `AnalyzeProblemUseCase`).
3.  **Data Layer (Infrastructure)**
    *   **Repositories (Implementation)**: Concrete implementations of domain interfaces.
    *   **Data Sources**: Remote API calls (Dio/Http), Local Storage (Hive/SharedPreferences).
    *   **DTOs**: Data Transfer Objects (JSON parsing).

### **Folder Structure**
```
lib/
├── main.dart                      # Entry point (ProviderScope)
├── app.dart                       # MaterialApp configuration
├── core/                          # Global shared code
│   ├── constants/                 # Assets, keys, constants
│   ├── theme/                     # AppTheme (Game Styles)
│   ├── router/                    # GoRouter configuration
│   ├── services/                  # Global services (Audio, Analytics)
│   └── utils/                     # Helpers (Validators, Formatters)
└── features/
    ├── auth/                      # Authentication Feature
    ├── onboarding/                # Onboarding Flow
    ├── dashboard/                 # Game World Home
    ├── problem_solver/            # Core: Camera/Input + Analysis
    └── gamification/              # XP, Levels, Rewards logic
        ├── data/
        ├── domain/
        └── presentation/
```

---

## 2. Screen-wise Widget Tree

### **A. Onboarding Screen**
*   `OnboardingScaffold` (Background with animated floating blocks)
    *   `PageView` (3 steps: Intro, Gamification, Setup)
        *   `OnboardingPage` (Mascot animation + Text bubble)
        *   `UserInputForm` (Name field, Avatar selector)
        *   `ConfidenceSlider` (Custom blocky slider)
    *   `PrimaryButton` (3D style "Start Adventure")

### **B. Home Dashboard (Game Village)**
*   `GameWorldScaffold` (Parallax background: Sky, Mountains, Village)
    *   `StatusBar` (Top: Level Badge, XP Bar, Coin Counter)
    *   `InteractiveMap` (Scrollable/Pannable View)
        *   `BuildingNode` (Solve Castle - Hero animation)
        *   `BuildingNode` (Review Library)
        *   `BuildingNode` (Shop Market)
    *   `BottomDock` (Quick Actions)

### **C. Problem Solver (The Arena)**
*   `SolverScaffold`
    *   `InputArea` (Camera Preview or Text Field)
    *   `AnalysisView` (Animated typing text from AI Buddy)
        *   `StepCard` (Collapsed initially, expand for details)
        *   `HintButton` (Costs coins/energy)
    *   `FeedbackOverlay` (Confetti + XP gain animation on completion)

---

## 3. Navigation Flow (GoRouter)
We use `go_router` for robust navigation handling.

*   **/**: Splash Screen (Checks auth state)
*   **/onboarding**: Onboarding Flow (if first time)
*   **/home**: Main Game Village
    *   **/solver**: Problem Solving Interface
    *   **/analysis/:id**: Detailed Problem Review
*   **/profile**: User Stats & Avatar Customization
*   **/shop**: Rewards Shop

---

## 4. State Management Strategy (Riverpod 2.0)
We will use **Riverpod** with code generation (`@riverpod`) for compile-time safety.

*   **Providers**:
    *   `userProvider`: Streams user stats (XP, Level, Coins).
    *   `problemControllerProvider`: Manages state of current problem analysis (Loading, Success, Error).
    *   `themeProvider`: Toggles themes (Day/Night mode in game world).
*   **State Objects**:
    *   Use `Freezed` unions for UI states: `Initial`, `Analyzing`, `FeedbackReady`, `Error`.

---

## 5. UI Theme Configuration (Game Style)
The UI must feel like a game. We avoid standard Material look.

*   **Colors**:
    *   Primary: `EmeraldGreen` (Success/Action)
    *   Secondary: `RoyalGold` (Rewards/Coins)
    *   Surface: `StoneGray` / `PaperWhite` (Card backgrounds)
    *   Shadows: Hard edge shadows (0 blur) for "pop" effect.
*   **Typography**:
    *   Headings: `Outfit` or `Fredoka One` (Rounded, friendly).
    *   Body: `Inter` or `Nunito` (Readable).
*   **Shapes**:
    *   BorderRadius: `16px` or `24px`.
    *   Borders: `2px solid` dark outline (Cartoon/Comic style).

---

## 6. Gamification Logic
This logic resides in `features/gamification/domain`.

### **XP Logic (Pseudo-code)**
```dart
int calculateXP(ProblemAttempt attempt) {
  int baseXP = 50;
  if (attempt.isCorrection) baseXP += 20; // Bonus for fixing mistakes
  if (attempt.inputMethod == InputMethod.handwritten) baseXP += 10; // Encouragement
  
  // Stretch goal: Streak multiplier
  baseXP = (baseXP * currentStreakMultiplier).round();
  return baseXP;
}
```

### **Leveling System**
*   Level 1: 0 - 200 XP
*   Level 2: 201 - 500 XP
*   Formula: `Level = floor(sqrt(TotalXP) * constant)`

---

## 7. Pseudo-Code: Problem Analysis
```dart
class ProblemAnalysisService {
  Future<AnalysisResult> analyze(File image) async {
    // 1. OCR / Vision API to get text
    String problemText = await aiService.extractText(image);
    
    // 2. Identify if it contains a solution
    bool hasSolution = await aiService.detectHandwriting(image);
    
    // 3. Generate Feedback
    if (hasSolution) {
      return await aiService.critiqueSolution(problemText);
    } else {
      return await aiService.generateHints(problemText);
    }
  }
}
```

---

## 8. Best Flutter Practices
*   **Immutability**: All state classes must be immutable.
*   **Responsive**: Use `LayoutBuilder` or `flutter_screenutil` (if needed) for tablets/phones.
*   **Strict Linting**: `flutter_lints` enabled.
*   **Dependency Injection**: Handled via Riverpod `Ref`.
*   **Assets**: Use `flutter_gen` to avoid typo-prone string paths for images (`Assets.images.avatar`).

