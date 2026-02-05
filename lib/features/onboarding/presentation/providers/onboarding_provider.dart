import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'onboarding_provider.g.dart';

@riverpod
class OnboardingController extends _$OnboardingController {
  @override
  OnboardingState build() {
    return const OnboardingState();
  }

  void updateGrade(String grade) {
    state = state.copyWith(grade: grade);
  }

  void updateConfidence(double confidence) {
    state = state.copyWith(confidence: confidence);
  }

  void updateName(String name) {
    state = state.copyWith(name: name);
  }
}

class OnboardingState {
  final String grade;
  final double confidence;
  final String name;

  const OnboardingState({
    this.grade = 'Grade 6',
    this.confidence = 50.0,
    this.name = '',
  });

  OnboardingState copyWith({String? grade, double? confidence, String? name}) {
    return OnboardingState(
      grade: grade ?? this.grade,
      confidence: confidence ?? this.confidence,
      name: name ?? this.name,
    );
  }
}
