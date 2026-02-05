import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/problem_solver_provider.dart';
import '../../../../core/presentation/widgets/blocky_button.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';
import '../../../../core/theme/app_theme.dart';

class ProblemSolverScreen extends ConsumerWidget {
  const ProblemSolverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(problemSolverProvider);
    final notifier = ref.read(problemSolverProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6), // Warm cream background
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('⭐', style: TextStyle(fontSize: 24)),
            const SizedBox(width: 8),
            Text(
              'Math Quest',
              style: GoogleFonts.fredoka(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            const Text('⭐', style: TextStyle(fontSize: 24)),
          ],
        ),
        centerTitle: true,
        backgroundColor: AppTheme.emeraldGreen,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white, size: 28),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome message
            _buildWelcomeCard(),

            const SizedBox(height: 20),

            // Input Selection
            _buildInputSection(context, notifier),

            const SizedBox(height: 20),

            // Image Preview
            if (state.imagePath != null)
              _buildImagePreview(state.imagePath!)
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .slideY(begin: 0.2, end: 0),

            // Problem Text Input/Display
            _buildProblemInput(context, state, notifier),

            const SizedBox(height: 20),

            // Action Buttons
            if (state.problemText != null &&
                state.problemText!.trim().isNotEmpty)
              _buildActionButtons(context, state, notifier),

            // Loading Indicator
            if (state.isLoading) _buildLoadingIndicator(),

            // Error Message
            if (state.error != null)
              _buildErrorMessage(state.error!, notifier)
                  .animate()
                  .shake(duration: 400.ms),

            // Hint Card
            if (state.showHint && state.hint != null)
              _buildHintCard(state.hint!)
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.3, end: 0),

            // Solution Card
            if (state.showSolution && state.solution != null)
              _buildSolutionCard(state.solution!)
                  .animate()
                  .fadeIn(duration: 500.ms)
                  .slideY(begin: 0.3, end: 0),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return BlockyCard(
      color: AppTheme.royalGold,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.textDark, width: 2),
            ),
            child: const Text(
              '🎮',
              style: TextStyle(fontSize: 36),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Math Quest Arena!',
                  style: GoogleFonts.fredoka(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Solve & Win Rewards! 🏆',
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildInputSection(
      BuildContext context, ProblemSolverNotifier notifier) {
    return BlockyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📸 Choose Your Input',
            style: GoogleFonts.fredoka(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: BlockyButton(
                  onPressed: notifier.takePhoto,
                  text: '📷 Camera',
                  color: AppTheme.skyBlue,
                  height: 70,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: BlockyButton(
                  onPressed: notifier.pickFromGallery,
                  text: '🖼️ Gallery',
                  color: const Color(0xFF9B59B6),
                  height: 70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Or type your problem below ⬇️',
              style: GoogleFonts.nunito(
                fontSize: 13,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 500.ms)
        .slideX(begin: -0.1, end: 0);
  }

  Widget _buildImagePreview(String imagePath) {
    return BlockyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '📷 Captured Image',
                style: GoogleFonts.fredoka(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2C3E50),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2ECC71),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black, width: 2),
                ),
                child: Text(
                  '✓ Analyzing...',
                  style: GoogleFonts.nunito(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.file(
                File(imagePath),
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProblemInput(
    BuildContext context,
    ProblemSolverState state,
    ProblemSolverNotifier notifier,
  ) {
    return BlockyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '✏️ Problem',
            style: GoogleFonts.fredoka(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('problem_text_field'),
            controller: TextEditingController(text: state.problemText)
              ..selection = TextSelection.fromPosition(
                TextPosition(offset: state.problemText?.length ?? 0),
              ),
            onChanged: notifier.setProblemText,
            maxLines: 5,
            style: GoogleFonts.nunito(
              fontSize: 16,
              color: const Color(0xFF2C3E50),
            ),
            decoration: InputDecoration(
              hintText: 'Type your math problem here or use camera/gallery...',
              hintStyle: GoogleFonts.nunito(color: Colors.grey),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.black, width: 2),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.black, width: 2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                    const BorderSide(color: Color(0xFF2ECC71), width: 3),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    ProblemSolverState state,
    ProblemSolverNotifier notifier,
  ) {
    return Column(
      children: [
        // First: Get Hint
        if (!state.showHint)
          BlockyButton(
            onPressed: notifier.getHint,
            text: '💡 Get a Hint First',
            color: const Color(0xFFF1C40F),
          ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2, end: 0),

        // After hint: Show Solution
        if (state.showHint && !state.showSolution) ...[
          const SizedBox(height: 12),
          BlockyButton(
            onPressed: notifier.getSolution,
            text: '📖 Still Stuck? Show Full Solution',
            color: const Color(0xFF2ECC71),
          )
              .animate()
              .fadeIn(duration: 300.ms, delay: 200.ms)
              .slideY(begin: 0.2, end: 0),
        ],

        // Always show reset
        const SizedBox(height: 12),
        BlockyButton(
          onPressed: notifier.reset,
          text: '🔄 New Problem',
          color: const Color(0xFF95A5A6),
        ),
      ],
    );
  }

  Widget _buildLoadingIndicator() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2ECC71)),
            strokeWidth: 3,
          ),
          const SizedBox(height: 12),
          Text(
            'Thinking...',
            style: GoogleFonts.fredoka(
              fontSize: 16,
              color: const Color(0xFF2C3E50),
            ),
          ),
        ],
      ),
    )
        .animate(onPlay: (controller) => controller.repeat())
        .fadeIn(duration: 800.ms)
        .then()
        .fadeOut(duration: 800.ms);
  }

  Widget _buildErrorMessage(String error, ProblemSolverNotifier notifier) {
    return BlockyCard(
      color: const Color(0xFFE74C3C),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.white, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              error,
              style: GoogleFonts.nunito(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: notifier.clearError,
          ),
        ],
      ),
    );
  }

  Widget _buildHintCard(String hint) {
    return BlockyCard(
      color: AppTheme.royalGold,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.textDark, width: 2),
                ),
                child: const Text('💡', style: TextStyle(fontSize: 32)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '💡 Power-Up Hint!',
                  style: GoogleFonts.fredoka(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.textDark, width: 2),
            ),
            child: Text(
              hint,
              style: GoogleFonts.nunito(
                fontSize: 16,
                color: AppTheme.textDark,
                height: 1.6,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              '💪 You can do it! Keep trying! 💪',
              style: GoogleFonts.fredoka(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.3, end: 0);
  }

  Widget _buildSolutionCard(dynamic solution) {
    return BlockyCard(
      color: AppTheme.emeraldGreen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.textDark, width: 2),
                ),
                child: const Text('🏆', style: TextStyle(fontSize: 32)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '🎉 Victory! You Did It!',
                  style: GoogleFonts.fredoka(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Steps with blocky styling
          ...List.generate(
            solution.steps.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppTheme.royalGold,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppTheme.textDark, width: 2),
                      boxShadow: const [
                        BoxShadow(
                          color: AppTheme.textDark,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: GoogleFonts.fredoka(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.textDark, width: 2),
                      ),
                      child: Text(
                        solution.steps[index],
                        style: GoogleFonts.nunito(
                          fontSize: 15,
                          color: AppTheme.textDark,
                          height: 1.6,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                        .animate(delay: (index * 100).ms)
                        .fadeIn(duration: 300.ms)
                        .slideX(begin: 0.2, end: 0),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Final Answer
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.royalGold,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.textDark, width: 3),
              boxShadow: const [
                BoxShadow(
                  color: AppTheme.textDark,
                  offset: Offset(4, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('🎯', style: TextStyle(fontSize: 24)),
                    const SizedBox(width: 8),
                    Text(
                      'Final Answer',
                      style: GoogleFonts.fredoka(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.textDark, width: 2),
                  ),
                  child: Text(
                    solution.finalAnswer,
                    style: GoogleFonts.nunito(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.textDark,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ).animate().scale(delay: 400.ms, duration: 400.ms),

          // Explanation
          if (solution.explanation != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.textDark, width: 2),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('💡', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      solution.explanation,
                      style: GoogleFonts.nunito(
                        fontSize: 14,
                        color: AppTheme.textDark,
                        height: 1.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
