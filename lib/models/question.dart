
class Question {
  int questionId;
  String title;
  List<String> choices;
  String selectedChoice;
  String? userSelectedChoice;

  Question({
    required this.questionId,
    required this.title,
    required this.choices,
    required this.selectedChoice,
    this.userSelectedChoice,
  });
}
