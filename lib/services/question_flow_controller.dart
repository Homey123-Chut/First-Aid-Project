import 'package:first_aid/models/question.dart';
import 'package:first_aid/services/question_service.dart';

class QuestionFlowController {
  final QuestionService _questionService = QuestionService();
  int _currentIndex = 0;
  String? _selectedAnswer;

  int get currentIndex => _currentIndex;
  String? get selectedAnswer => _selectedAnswer;

  void setSelectedAnswer(String? answer) {
    _selectedAnswer = answer;
  }

  void resetSelection() {
    _selectedAnswer = null;
  }

  bool canProceed() {
    return _questionService.canProceed(_selectedAnswer);
  }

  void saveCurrentAnswer(Question currentQuestion) {
    if (_selectedAnswer != null) {
      _questionService.saveAnswer(currentQuestion, _selectedAnswer!);
    }
  }

  bool isLastQuestion(int totalQuestions) {
    return _questionService.isLastQuestion(_currentIndex, totalQuestions);
  }

  void moveToNextQuestion(List<Question> questions) {
    _currentIndex = _questionService.getNextQuestionIndex(_currentIndex);
    _selectedAnswer = questions[_currentIndex].userSelectedChoice;
  }

  List<String> collectAllAnswers(List<Question> questions) {
    return _questionService.collectAnswers(questions);
  }

  void initializeWithQuestion(Question question) {
    _selectedAnswer = question.userSelectedChoice;
  }
}
