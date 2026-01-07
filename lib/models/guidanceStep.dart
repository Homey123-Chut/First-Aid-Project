class GuidanceStep {
  final int stepNumber;
  final String instruction;
  final String? imagePath;

  GuidanceStep({
    required this.stepNumber,
    required this.instruction,
    this.imagePath,
  });
}