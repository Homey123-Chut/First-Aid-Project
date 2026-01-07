import '../models/question.dart';
import '../data/question_data.dart' as question_data;

class QuestionService {
  
  List<Question> getQuestionsForSymptom(String symptomKey) {
    return question_data.getQuestionsForSymptom(symptomKey);
  }

  bool areAllQuestionsAnswered(List<Question> questions) {
    return questions.every((question) => question.userSelectedChoice != null);
  }

  int getAnsweredCount(List<Question> questions) {
    return questions.where((question) => question.userSelectedChoice != null).length;
  }

  bool isLastQuestion(int currentIndex, int totalQuestions) {
    return currentIndex >= totalQuestions - 1;
  }

  int getNextQuestionIndex(int currentIndex) {
    return currentIndex + 1;
  }

  List<String> collectAnswers(List<Question> questions) {
    return questions
        .where((q) => q.userSelectedChoice != null)
        .map((q) => q.userSelectedChoice!)
        .toList();
  }

  void saveAnswer(Question question, String answer) {
    question.userSelectedChoice = answer;
  }



  bool canProceed(String? selectedChoice) {
    return selectedChoice != null;
  }

 
 
}
