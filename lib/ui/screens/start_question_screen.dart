import 'package:first_aid/ui/screens/question_screen.dart';
import 'package:flutter/material.dart';
import 'package:first_aid/models/firstAidCategory.dart';
import 'package:first_aid/ui/widgets/buttom.dart';
import 'package:first_aid/services/question_service.dart';

class StartQuestionScreen extends StatefulWidget {
  final FirstAidCategory category;

  const StartQuestionScreen({
    super.key,
    required this.category,
  });

  @override
  State<StartQuestionScreen> createState() => _StartQuestionScreenState();
}

class _StartQuestionScreenState extends State<StartQuestionScreen> {
  final QuestionService _questionService = QuestionService();

  void goBack(BuildContext context) {
    Navigator.pop(context);
  }

  void letStarted() {
    final questions = _questionService.getQuestionsForSymptom(widget.category.symptomKey);
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuestionScreen(
          questions: questions,
          symptomName: widget.category.title,
          imagePath: widget.category.imagePath,
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A237E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 30,
            color: Colors.white,
          ),
          onPressed: () => goBack(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                   
                    Container(
                      width: 150,
                      height: 150,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/question_mark.png',
                        fit: BoxFit.cover,
                        
                      ),
                    ),
                    
                    const SizedBox(height: 50),
                    
                    const Text(
                      'Check Situation Before Helping',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    
                    const SizedBox(height: 60),
                    
                    const Text(
                      'Please answer\nmore Questions',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    
                    const SizedBox(height: 60),
                    
                    ElevatedButton(
                      onPressed: letStarted,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF50),
                        padding: const EdgeInsets.symmetric(
                          vertical: 18,
                          horizontal: 50,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        minimumSize: const Size(250, 0),
                      ),
                      child: const Text(
                        'Lets Started',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          CustomBottomNavBar(),
        ],
      ),
    );
  }
}
