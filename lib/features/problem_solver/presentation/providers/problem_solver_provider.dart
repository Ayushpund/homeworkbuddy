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
    bool clearError = false,
  }) {
    return ProblemSolverState(
      problemText: problemText ?? this.problemText,
      imagePath: imagePath ?? this.imagePath,
      hint: hint ?? this.hint,
      solution: solution ?? this.solution,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      showHint: showHint ?? this.showHint,
      showSolution: showSolution ?? this.showSolution,
    );
  }
}

// Provider
final geminiDataSourceProvider = Provider((ref) => GeminiRemoteDataSource());

final problemSolverProvider =
    StateNotifierProvider<ProblemSolverNotifier, ProblemSolverState>(
  (ref) => ProblemSolverNotifier(ref.read(geminiDataSourceProvider)),
);

class ProblemSolverNotifier extends StateNotifier<ProblemSolverState> {
  final GeminiRemoteDataSource _dataSource;
  final ImagePicker _picker = ImagePicker();

  ProblemSolverNotifier(this._dataSource) : super(const ProblemSolverState());

  // Take photo
  Future<void> takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (photo != null) {
        state = state.copyWith(
          imagePath: photo.path,
          isLoading: true,
          clearError: true,
        );
        await _analyzeImage(photo.path);
      }
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to take photo: $e',
        isLoading: false,
      );
    }
  }

  // Pick from gallery
  Future<void> pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null) {
        state = state.copyWith(
          imagePath: image.path,
          isLoading: true,
          clearError: true,
        );
        await _analyzeImage(image.path);
      }
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to pick image: $e',
        isLoading: false,
      );
    }
  }

  // Type problem manually
  void setProblemText(String text) {
    state = state.copyWith(
      problemText: text,
      clearError: true,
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
      final errorMessage = _getErrorMessage(e.toString());
      state = state.copyWith(
        error: errorMessage,
        isLoading: false,
      );
    }
  }

  // Get hint
  Future<void> getHint() async {
    if (state.problemText == null || state.problemText!.trim().isEmpty) {
      state = state.copyWith(error: 'Please enter or capture a problem first');
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final hint = await _dataSource.getHint(state.problemText!);
      state = state.copyWith(
        hint: hint,
        showHint: true,
        isLoading: false,
      );
    } catch (e) {
      final errorMessage = _getErrorMessage(e.toString());
      state = state.copyWith(
        error: errorMessage,
        isLoading: false,
      );
    }
  }

  // Get full solution
  Future<void> getSolution() async {
    if (state.problemText == null || state.problemText!.trim().isEmpty) {
      state = state.copyWith(error: 'Please enter or capture a problem first');
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final solutionData = await _dataSource.getSolution(state.problemText!);
      final solution = SolutionResponse.fromJson(solutionData);
      state = state.copyWith(
        solution: solution,
        showSolution: true,
        isLoading: false,
      );
    } catch (e) {
      final errorMessage = _getErrorMessage(e.toString());
      state = state.copyWith(
        error: errorMessage,
        isLoading: false,
      );
    }
  }

  // Reset to initial state
  void reset() {
    state = const ProblemSolverState();
  }

  // Clear error
  void clearError() {
    state = state.copyWith(clearError: true);
  }

  // Get user-friendly error message
  String _getErrorMessage(String error) {
    if (error.contains('Network is unreachable') ||
        error.contains('SocketException') ||
        error.contains('Connection failed')) {
      return '📡 No internet connection! Please connect to WiFi or mobile data to use AI features.';
    } else if (error.contains('GEMINI_API_KEY not found')) {
      return '🔑 API key missing! Please add your Gemini API key to the .env file.';
    } else if (error.contains('API key not valid')) {
      return '🔑 Invalid API key! Please check your Gemini API key in the .env file.';
    } else if (error.contains('No math problem')) {
      return '📷 No math problem found in image. Please try again with a clearer photo.';
    } else {
      return '❌ Something went wrong. Please try again.';
    }
  }
}
