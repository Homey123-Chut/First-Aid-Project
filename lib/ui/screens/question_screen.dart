import 'package:flutter/material.dart';
import 'package:first_aid/models/question.dart';
import 'package:first_aid/ui/widgets/question_card.dart';
import 'package:first_aid/ui/screens/start_helping.dart';
import 'package:first_aid/services/question_flow_controller.dart';

class QuestionScreen extends StatefulWidget {
  final List<Question> questions;
  final String symptomName;
  final String imagePath;

  const QuestionScreen({
    super.key,
    required this.questions,
    required this.symptomName,
    required this.imagePath,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final QuestionFlowController controller = QuestionFlowController();

  @override
  void initState() {
    super.initState();
    controller.initializeWithQuestion(widget.questions[0]);
  }

  void goBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    Question currentQuestion = widget.questions[controller.currentIndex];
    
    return Scaffold(
      backgroundColor: const Color(0xFF1A237E),
      
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 30, color: Colors.white),
          onPressed: goBack,
        ),
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    
                    const QuestionIcon(),
                    const SizedBox(height: 30),
                    

                    QuestionNumberBadge(questionNumber: controller.currentIndex + 1),
                    const SizedBox(height: 30),
                    

                    Text(
                      currentQuestion.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    ...currentQuestion.choices.map((choice) {
                      return ChoiceButton(
                        choice: choice,
                        isSelected: controller.selectedAnswer == choice,
                        onTap: () {
                          setState(() {
                            controller.setSelectedAnswer(choice);
                          });
                        },
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            ElevatedButton(
              onPressed: controller.canProceed()
                  ? () {
                      controller.saveCurrentAnswer(currentQuestion);
                      
                      if (controller.isLastQuestion(widget.questions.length)) {
                        List<String> answers = controller.collectAllAnswers(widget.questions);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StartHelpingScreen(
                              symptomName: widget.symptomName,
                              answers: answers,
                              imagePath: widget.imagePath,
                            ),
                          ),
                        );
                      } else {
                        setState(() {
                          controller.moveToNextQuestion(widget.questions);
                        });
                      }
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4CAF50),
                disabledBackgroundColor: Colors.grey,
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                minimumSize: const Size(250, 0),
              ),
              child: Text(
                controller.isLastQuestion(widget.questions.length)
                    ? 'Finish'
                    : 'Next',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
