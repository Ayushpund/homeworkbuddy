import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/presentation/widgets/blocky_button.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../providers/onboarding_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Color(0xFFF5F5F5), // Light gray background for better contrast
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                children: [
                  _buildIntroPage(),
                  _buildGamificationPage(),
                  _buildSetupPage(),
                ],
              ),
            ),
            _buildBottomControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildIntroPage() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.skyBlue,
              border: Border.all(color: Colors.black, width: 3),
              boxShadow: [BoxShadow(color: Colors.black, offset: Offset(4, 4))],
            ),
            child: Icon(Icons.smart_toy, size: 100, color: Colors.white),
          ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
          const SizedBox(height: 32),
          Text(
            "Hi, I'm Buddy!",
            style: AppTheme.headingStyle.copyWith(
              fontSize: 32,
              color: AppTheme.textDark,
            ),
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),
          const SizedBox(height: 16),
          BlockyCard(
            color: Color(0xFFFFF9C4), // Light yellow paper feel
            child: Text(
              "I'm here to help you crush math anxiety. We'll solve problems, build a village, and have fun!",
              style: AppTheme.bodyStyle.copyWith(
                fontSize: 18,
                color: AppTheme.textDark,
              ),
              textAlign: TextAlign.center,
            ),
          ).animate().fadeIn(delay: 600.ms),
        ],
      ),
    );
  }

  Widget _buildGamificationPage() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildGameIcon(Icons.shield, AppTheme.emeraldGreen, "Solve"),
              _buildGameIcon(Icons.star, AppTheme.royalGold, "XP"),
              _buildGameIcon(
                  Icons.emoji_events, Colors.purpleAccent, "Rewards"),
            ],
          ).animate().scale(delay: 200.ms),
          const SizedBox(height: 40),
          Text(
            "Normalize Mistakes",
            style: AppTheme.headingStyle.copyWith(
              fontSize: 28,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 16),
          BlockyCard(
            child: Column(
              children: [
                Text(
                  "🚫 No 'Wrong' Answers",
                  style: AppTheme.bodyStyle.copyWith(
                      fontWeight: FontWeight.bold, color: Colors.redAccent),
                ),
                SizedBox(height: 8),
                Text(
                  "✅ Meaningful Feedback",
                  style: AppTheme.bodyStyle.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.emeraldGreen),
                ),
                SizedBox(height: 16),
                Text(
                  "Every mistake is just a stepping stone to a higher level. Let's learn together!",
                  textAlign: TextAlign.center,
                  style: AppTheme.bodyStyle.copyWith(
                    color: AppTheme.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameIcon(IconData icon, Color color, String label) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black, width: 2),
            boxShadow: [BoxShadow(color: Colors.black, offset: Offset(2, 2))],
          ),
          child: Icon(icon, color: Colors.white, size: 32),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: AppTheme.headingStyle.copyWith(
            fontSize: 16,
            color: AppTheme.textDark,
          ),
        )
      ],
    );
  }

  Widget _buildSetupPage() {
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 40),
            Text(
              "Tell me about you",
              style: AppTheme.headingStyle.copyWith(
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "What's your name?",
              style: AppTheme.bodyStyle.copyWith(
                color: AppTheme.textDark,
              ),
            ),
            SizedBox(height: 8),
            TextFormField(
              onChanged: controller.updateName,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                hintText: "Enter your name",
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Which grade are you in?",
              style: AppTheme.bodyStyle.copyWith(
                color: AppTheme.textDark,
              ),
            ),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black, width: 2),
                boxShadow: [
                  BoxShadow(color: Colors.black, offset: Offset(2, 2))
                ],
              ),
              child: DropdownButton<String>(
                value: state.grade,
                isExpanded: true,
                underline: SizedBox(),
                items: [
                  "Grade 6",
                  "Grade 7",
                  "Grade 8",
                  "Grade 9",
                  "High School"
                ]
                    .map((e) => DropdownMenuItem(
                        value: e, child: Text(e, style: AppTheme.bodyStyle)))
                    .toList(),
                onChanged: (v) => controller.updateGrade(v!),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Math Confidence Level",
              style: AppTheme.bodyStyle.copyWith(
                color: AppTheme.textDark,
              ),
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AppTheme.emeraldGreen,
                inactiveTrackColor: Colors.grey[300],
                thumbColor: AppTheme.royalGold,
                thumbShape: RoundSliderThumbShape(enabledThumbRadius: 12),
                trackHeight: 16,
                overlayShape: RoundSliderOverlayShape(overlayRadius: 24),
              ),
              child: Slider(
                value: state.confidence,
                min: 0,
                max: 100,
                divisions: 10,
                label: "${state.confidence.toInt()}%",
                onChanged: controller.updateConfidence,
              ),
            ),
            Center(
              child: Text(
                state.confidence > 70
                    ? "I love Math! 🚀"
                    : state.confidence > 40
                        ? "It's okay 🙂"
                        : "Math is scary 😨",
                style: AppTheme.bodyStyle.copyWith(
                  color: AppTheme.textDark,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Dots indicator
          Row(
            children: List.generate(3, (index) {
              return AnimatedContainer(
                duration: 300.ms,
                margin: EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: _currentPage == index ? 24 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? AppTheme.textDark
                      : Colors.grey[400],
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),

          BlockyButton(
            text: _currentPage == 2 ? "Let's Go!" : "Next",
            onPressed: () {
              if (_currentPage < 2) {
                _pageController.nextPage(
                    duration: 300.ms, curve: Curves.easeInOut);
              } else {
                context.go('/home');
              }
            },
          ),
        ],
      ),
    );
  }
}
