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

  Map<String, dynamic> toJson() {
    return {
      'problem': problem,
      'hint': hint,
      'steps': steps,
      'finalAnswer': finalAnswer,
      'explanation': explanation,
    };
  }

  @override
  List<Object?> get props => [problem, hint, steps, finalAnswer, explanation];
}
