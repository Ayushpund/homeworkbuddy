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
