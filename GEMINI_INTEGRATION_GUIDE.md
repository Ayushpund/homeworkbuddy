# Gemini API Integration Guide - Math Problem Solver

## 🎯 Feature Overview

This guide will help you implement a math problem solver that:
1. **Accepts input via**:
   - 📷 Camera capture
   - 🖼️ Gallery upload
   - ⌨️ Text input

2. **AI-powered solution flow**:
   - First provides a **hint** to guide the student
   - If student still struggles, provides **step-by-step solution**
   - Encourages learning through guided problem-solving

---

## 📦 Step 1: Add Required Dependencies

Add these packages to your `pubspec.yaml`:

```yaml
dependencies:
  # Existing dependencies...
  
  # Image Handling
  image_picker: ^1.0.7
  
  # Gemini AI
  google_generative_ai: ^0.2.2
  
  # File handling
  path_provider: ^2.1.2
  
  # Permissions
  permission_handler: ^11.2.0
```

Run: `flutter pub get`

---

## 🔑 Step 2: Get Gemini API Key

1. Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Create a new API key
3. Store it securely (we'll use environment variables)

### Create `.env` file in project root:
```
GEMINI_API_KEY=your_api_key_here
```

### Add to `.gitignore`:
```
.env
```

### Add flutter_dotenv dependency:
```yaml
dependencies:
  flutter_dotenv: ^5.1.0
```

### Update pubspec.yaml assets:
```yaml
flutter:
  assets:
    - .env
    - assets/images/
    - assets/animations/
```

---

## 🏗️ Step 3: Project Structure

Create these new files:

```
lib/
├── features/
│   └── problem_solver/
│       ├── data/
│       │   ├── models/
│       │   │   ├── problem_input.dart
│       │   │   ├── solution_response.dart
│       │   │   └── hint_response.dart
│       │   ├── repositories/
│       │   │   └── gemini_repository_impl.dart
│       │   └── datasources/
│       │       └── gemini_remote_datasource.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   ├── math_problem.dart
│       │   │   └── solution.dart
│       │   ├── repositories/
│       │   │   └── gemini_repository.dart
│       │   └── usecases/
│       │       ├── get_hint.dart
│       │       ├── get_solution.dart
│       │       └── analyze_image.dart
│       └── presentation/
│           ├── providers/
│           │   └── problem_solver_provider.dart
│           ├── screens/
│           │   └── problem_solver_screen.dart
│           └── widgets/
│               ├── input_selector.dart
│               ├── hint_card.dart
│               ├── solution_card.dart
│               └── image_preview.dart
```

---

## 💻 Step 4: Implementation Code

### 4.1 Data Models

**`lib/features/problem_solver/data/models/problem_input.dart`**
```dart
import 'package:equatable/equatable.dart';

enum InputType { camera, gallery, text }

class ProblemInput extends Equatable {
  final String? imagePath;
  final String? textProblem;
  final InputType inputType;

  const ProblemInput({
    this.imagePath,
    this.textProblem,
    required this.inputType,
  });

  @override
  List<Object?> get props => [imagePath, textProblem, inputType];
}
```

**`lib/features/problem_solver/data/models/solution_response.dart`**
```dart
import 'package:equatable/equatable.dart';

class SolutionResponse extends Equatable {
  final String problem;
  final String hint;
  final List<String> steps;
  final String finalAnswer;
  final String explanation;

  const SolutionResponse({
    required this.problem,
    required this.hint,
    required this.steps,
    required this.finalAnswer,
    required this.explanation,
  });

  factory SolutionResponse.fromJson(Map<String, dynamic> json) {
    return SolutionResponse(
      problem: json['problem'] ?? '',
      hint: json['hint'] ?? '',
      steps: List<String>.from(json['steps'] ?? []),
      finalAnswer: json['finalAnswer'] ?? '',
      explanation: json['explanation'] ?? '',
    );
  }

  @override
  List<Object?> get props => [problem, hint, steps, finalAnswer, explanation];
}
```

### 4.2 Gemini Service

**`lib/features/problem_solver/data/datasources/gemini_remote_datasource.dart`**
```dart
import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiRemoteDataSource {
  late final GenerativeModel _model;
  late final GenerativeModel _visionModel;

  GeminiRemoteDataSource() {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    
    // Text model
    _model = GenerativeModel(
      model: 'gemini-pro',
      apiKey: apiKey,
    );
    
    // Vision model for images
    _visionModel = GenerativeModel(
      model: 'gemini-pro-vision',
      apiKey: apiKey,
    );
  }

  /// Get hint for a math problem
  Future<String> getHint(String problem) async {
    final prompt = '''
You are a helpful math tutor. A student is stuck on this problem:

"$problem"

Provide ONLY a helpful hint (2-3 sentences) that guides them toward the solution WITHOUT giving away the answer. Focus on:
- What concept they should think about
- What the first step might be
- A guiding question to help them think

Do NOT solve the problem. Just give a gentle nudge in the right direction.
''';

    final response = await _model.generateContent([Content.text(prompt)]);
    return response.text ?? 'Unable to generate hint';
  }

  /// Get full step-by-step solution
  Future<Map<String, dynamic>> getSolution(String problem) async {
    final prompt = '''
You are a patient math tutor. Solve this problem step-by-step:

"$problem"

Provide your response in this EXACT JSON format:
{
  "problem": "restate the problem clearly",
  "hint": "a brief hint (what you would tell them first)",
  "steps": [
    "Step 1: Clear explanation",
    "Step 2: Clear explanation",
    "Step 3: Clear explanation"
  ],
  "finalAnswer": "the final answer",
  "explanation": "why this approach works (1-2 sentences)"
}

Make sure each step is clear and educational. Use simple language.
''';

    final response = await _model.generateContent([Content.text(prompt)]);
    final text = response.text ?? '{}';
    
    // Parse JSON response
    try {
      // Extract JSON from markdown code blocks if present
      String jsonText = text;
      if (text.contains('```json')) {
        jsonText = text.split('```json')[1].split('```')[0].trim();
      } else if (text.contains('```')) {
        jsonText = text.split('```')[1].split('```')[0].trim();
      }
      
      return _parseJsonResponse(jsonText);
    } catch (e) {
      // Fallback if JSON parsing fails
      return {
        'problem': problem,
        'hint': 'Try breaking this down step by step',
        'steps': [text],
        'finalAnswer': 'See steps above',
        'explanation': 'Work through each step carefully',
      };
    }
  }

  /// Analyze image and extract math problem
  Future<String> analyzeImage(String imagePath) async {
    final imageFile = File(imagePath);
    final imageBytes = await imageFile.readAsBytes();

    final prompt = '''
You are analyzing an image of a math problem. 

1. Extract the EXACT text of the math problem from the image
2. If there are multiple problems, extract all of them
3. Format the problem clearly

Respond with ONLY the problem text, nothing else.
''';

    final response = await _visionModel.generateContent([
      Content.multi([
        TextPart(prompt),
        DataPart('image/jpeg', imageBytes),
      ])
    ]);

    return response.text ?? 'Unable to read problem from image';
  }

  Map<String, dynamic> _parseJsonResponse(String jsonText) {
    // Simple JSON parser (you might want to use dart:convert)
    final lines = jsonText.split('\n');
    final result = <String, dynamic>{};
    final steps = <String>[];
    
    bool inSteps = false;
    
    for (var line in lines) {
      line = line.trim();
      
      if (line.contains('"problem"')) {
        result['problem'] = _extractValue(line);
      } else if (line.contains('"hint"')) {
        result['hint'] = _extractValue(line);
      } else if (line.contains('"steps"')) {
        inSteps = true;
      } else if (line.contains('"finalAnswer"')) {
        result['finalAnswer'] = _extractValue(line);
        inSteps = false;
      } else if (line.contains('"explanation"')) {
        result['explanation'] = _extractValue(line);
      } else if (inSteps && line.startsWith('"')) {
        steps.add(_extractValue(line));
      }
    }
    
    result['steps'] = steps;
    return result;
  }

  String _extractValue(String line) {
    final start = line.indexOf('"', line.indexOf(':')) + 1;
    final end = line.lastIndexOf('"');
    if (start > 0 && end > start) {
      return line.substring(start, end);
    }
    return '';
  }
}
```

### 4.3 State Management with Riverpod

**`lib/features/problem_solver/presentation/providers/problem_solver_provider.dart`**
```dart
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/datasources/gemini_remote_datasource.dart';
import '../../data/models/solution_response.dart';

// State classes
class ProblemSolverState {
  final String? problemText;
  final String? imagePath;
  final String? hint;
  final SolutionResponse? solution;
  final bool isLoading;
  final String? error;
  final bool showHint;
  final bool showSolution;

  const ProblemSolverState({
    this.problemText,
    this.imagePath,
    this.hint,
    this.solution,
    this.isLoading = false,
    this.error,
    this.showHint = false,
    this.showSolution = false,
  });

  ProblemSolverState copyWith({
    String? problemText,
    String? imagePath,
    String? hint,
    SolutionResponse? solution,
    bool? isLoading,
    String? error,
    bool? showHint,
    bool? showSolution,
  }) {
    return ProblemSolverState(
      problemText: problemText ?? this.problemText,
      imagePath: imagePath ?? this.imagePath,
      hint: hint ?? this.hint,
      solution: solution ?? this.solution,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      showHint: showHint ?? this.showHint,
      showSolution: showSolution ?? this.showSolution,
    );
  }
}

// Provider
final geminiDataSourceProvider = Provider((ref) => GeminiRemoteDataSource());

final problemSolverProvider = StateNotifierProvider<ProblemSolverNotifier, ProblemSolverState>(
  (ref) => ProblemSolverNotifier(ref.read(geminiDataSourceProvider)),
);

class ProblemSolverNotifier extends StateNotifier<ProblemSolverState> {
  final GeminiRemoteDataSource _dataSource;
  final ImagePicker _picker = ImagePicker();

  ProblemSolverNotifier(this._dataSource) : super(const ProblemSolverState());

  // Take photo
  Future<void> takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        state = state.copyWith(
          imagePath: photo.path,
          isLoading: true,
          error: null,
        );
        await _analyzeImage(photo.path);
      }
    } catch (e) {
      state = state.copyWith(error: 'Failed to take photo: $e', isLoading: false);
    }
  }

  // Pick from gallery
  Future<void> pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        state = state.copyWith(
          imagePath: image.path,
          isLoading: true,
          error: null,
        );
        await _analyzeImage(image.path);
      }
    } catch (e) {
      state = state.copyWith(error: 'Failed to pick image: $e', isLoading: false);
    }
  }

  // Type problem manually
  void setProblemText(String text) {
    state = state.copyWith(
      problemText: text,
      imagePath: null,
      error: null,
    );
  }

  // Analyze image
  Future<void> _analyzeImage(String imagePath) async {
    try {
      final problemText = await _dataSource.analyzeImage(imagePath);
      state = state.copyWith(
        problemText: problemText,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to analyze image: $e',
        isLoading: false,
      );
    }
  }

  // Get hint
  Future<void> getHint() async {
    if (state.problemText == null || state.problemText!.isEmpty) {
      state = state.copyWith(error: 'Please enter or capture a problem first');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final hint = await _dataSource.getHint(state.problemText!);
      state = state.copyWith(
        hint: hint,
        showHint: true,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to get hint: $e',
        isLoading: false,
      );
    }
  }

  // Get full solution
  Future<void> getSolution() async {
    if (state.problemText == null || state.problemText!.isEmpty) {
      state = state.copyWith(error: 'Please enter or capture a problem first');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final solutionData = await _dataSource.getSolution(state.problemText!);
      final solution = SolutionResponse.fromJson(solutionData);
      state = state.copyWith(
        solution: solution,
        showSolution: true,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to get solution: $e',
        isLoading: false,
      );
    }
  }

  // Reset
  void reset() {
    state = const ProblemSolverState();
  }
}
```

---

## 🎨 Step 5: UI Implementation

### 5.1 Problem Solver Screen

**`lib/features/problem_solver/presentation/screens/problem_solver_screen.dart`**
```dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/problem_solver_provider.dart';
import '../../../../core/presentation/widgets/blocky_button.dart';
import '../../../../core/presentation/widgets/blocky_card.dart';

class ProblemSolverScreen extends ConsumerWidget {
  const ProblemSolverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(problemSolverProvider);
    final notifier = ref.read(problemSolverProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          '🧮 Problem Solver',
          style: GoogleFonts.fredoka(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF2ECC71),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input Selection
            _buildInputSection(context, notifier),
            
            const SizedBox(height: 20),
            
            // Image Preview
            if (state.imagePath != null) _buildImagePreview(state.imagePath!),
            
            // Problem Text Input/Display
            _buildProblemInput(context, state, notifier),
            
            const SizedBox(height: 20),
            
            // Action Buttons
            if (state.problemText != null && state.problemText!.isNotEmpty)
              _buildActionButtons(context, state, notifier),
            
            // Loading Indicator
            if (state.isLoading) _buildLoadingIndicator(),
            
            // Error Message
            if (state.error != null) _buildErrorMessage(state.error!),
            
            // Hint Card
            if (state.showHint && state.hint != null)
              _buildHintCard(state.hint!),
            
            // Solution Card
            if (state.showSolution && state.solution != null)
              _buildSolutionCard(state.solution!),
          ],
        ),
      ),
    );
  }

  Widget _buildInputSection(BuildContext context, ProblemSolverNotifier notifier) {
    return BlockyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📸 How do you want to input the problem?',
            style: GoogleFonts.fredoka(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: BlockyButton(
                  onPressed: notifier.takePhoto,
                  label: '📷 Camera',
                  backgroundColor: const Color(0xFF3498DB),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: BlockyButton(
                  onPressed: notifier.pickFromGallery,
                  label: '🖼️ Gallery',
                  backgroundColor: const Color(0xFF9B59B6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImagePreview(String imagePath) {
    return BlockyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📷 Captured Image',
            style: GoogleFonts.fredoka(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(
              File(imagePath),
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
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
            controller: TextEditingController(text: state.problemText),
            onChanged: notifier.setProblemText,
            maxLines: 4,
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
        if (!state.showHint)
          BlockyButton(
            onPressed: notifier.getHint,
            label: '💡 Get a Hint',
            backgroundColor: const Color(0xFFF1C40F),
          ),
        
        if (state.showHint && !state.showSolution)
          const SizedBox(height: 12),
        
        if (state.showHint && !state.showSolution)
          BlockyButton(
            onPressed: notifier.getSolution,
            label: '📖 Show Full Solution',
            backgroundColor: const Color(0xFF2ECC71),
          ),
        
        const SizedBox(height: 12),
        
        BlockyButton(
          onPressed: notifier.reset,
          label: '🔄 New Problem',
          backgroundColor: const Color(0xFF95A5A6),
        ),
      ],
    );
  }

  Widget _buildLoadingIndicator() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2ECC71)),
        ),
      ),
    );
  }

  Widget _buildErrorMessage(String error) {
    return BlockyCard(
      backgroundColor: const Color(0xFFE74C3C),
      child: Row(
        children: [
          const Icon(Icons.error, color: Colors.white),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              error,
              style: GoogleFonts.nunito(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHintCard(String hint) {
    return BlockyCard(
      backgroundColor: const Color(0xFFFFF9E6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb, color: Color(0xFFF1C40F), size: 28),
              const SizedBox(width: 8),
              Text(
                'Hint',
                style: GoogleFonts.fredoka(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2C3E50),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            hint,
            style: GoogleFonts.nunito(
              fontSize: 16,
              color: const Color(0xFF2C3E50),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSolutionCard(dynamic solution) {
    return BlockyCard(
      backgroundColor: const Color(0xFFE8F8F5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Color(0xFF2ECC71), size: 28),
              const SizedBox(width: 8),
              Text(
                'Step-by-Step Solution',
                style: GoogleFonts.fredoka(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2C3E50),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Steps
          ...List.generate(
            solution.steps.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2ECC71),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: GoogleFonts.fredoka(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      solution.steps[index],
                      style: GoogleFonts.nunito(
                        fontSize: 15,
                        color: const Color(0xFF2C3E50),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const Divider(thickness: 2, color: Colors.black),
          
          // Final Answer
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF2ECC71),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.black, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '✅ Final Answer',
                  style: GoogleFonts.fredoka(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  solution.finalAnswer,
                  style: GoogleFonts.nunito(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## 🔌 Step 6: Integration with Dashboard

Update your dashboard to navigate to the Problem Solver screen:

**In `dashboard_screen.dart`**, add navigation to Problem Solver when "Problem Arena" is tapped:

```dart
// Import
import '../../../problem_solver/presentation/screens/problem_solver_screen.dart';

// In your Problem Arena button:
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const ProblemSolverScreen()),
  );
},
```

---

## ⚙️ Step 7: Platform Configuration

### Android Permissions (`android/app/src/main/AndroidManifest.xml`):
```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.INTERNET"/>
```

### iOS Permissions (`ios/Runner/Info.plist`):
```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to capture math problems</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to select problem images</string>
```

---

## 🚀 Step 8: Initialize and Run

### Update `main.dart`:
```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables
  await dotenv.load(fileName: ".env");
  
  runApp(const ProviderScope(child: MyApp()));
}
```

---

## ✅ Testing Checklist

- [ ] Camera capture works
- [ ] Gallery selection works
- [ ] Text input works
- [ ] Image analysis extracts problem correctly
- [ ] Hint provides guidance without revealing answer
- [ ] Full solution shows step-by-step breakdown
- [ ] UI is responsive and matches game theme
- [ ] Error handling works properly
- [ ] Loading states display correctly

---

## 🎯 User Flow

1. **Student opens Problem Solver**
2. **Chooses input method**: Camera, Gallery, or Text
3. **Problem is displayed** (extracted from image or typed)
4. **Clicks "Get a Hint"** → AI provides guidance
5. **If still stuck, clicks "Show Full Solution"** → Step-by-step answer
6. **Learns from the solution** and can try a new problem

---

## 🔒 Security Best Practices

1. **Never commit `.env` file** to version control
2. **Use environment variables** for API keys
3. **Validate user input** before sending to API
4. **Handle API errors gracefully**
5. **Implement rate limiting** if needed

---

## 📚 Additional Resources

- [Gemini API Documentation](https://ai.google.dev/docs)
- [Flutter Image Picker](https://pub.dev/packages/image_picker)
- [Riverpod Documentation](https://riverpod.dev/)

---

## 🎨 Customization Ideas

- Add XP rewards for solving problems
- Track problem history
- Add difficulty levels
- Implement streak tracking
- Add subject categories (Algebra, Geometry, etc.)
- Voice input for problems
- LaTeX rendering for complex equations

---

**Happy Coding! 🚀**
