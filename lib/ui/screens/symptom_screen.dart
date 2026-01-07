import 'package:flutter/material.dart';
import 'package:first_aid/models/firstAidCategory.dart';
import 'package:first_aid/ui/screens/start_question_screen.dart';
import 'package:first_aid/ui/widgets/buttom.dart';

class SymptomDetailScreen extends StatefulWidget {
  final FirstAidCategory category;

  const SymptomDetailScreen({
    super.key,
    required this.category,
  });

  @override
  State<SymptomDetailScreen> createState() => _SymptomDetailScreenState();
}

class _SymptomDetailScreenState extends State<SymptomDetailScreen> {

  void goBack() {
    Navigator.pop(context);
  }

  void question() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StartQuestionScreen(category: widget.category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 30,
            color: Colors.black,
          ),
          onPressed: goBack,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                    
                    Container(
                      width: double.infinity,
                      height: 300,
                      color: Colors.white,
                      child: Image.asset(
                        widget.category.imagePath,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 30),

                    Text(
                      widget.category.title,
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A237E),
                      ),
                    ),

                    const SizedBox(height: 30),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.category.title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            widget.category.description,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 60),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4CAF50),
                          fixedSize: const Size(150, 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: question,
                        child: const Text(
                          'Question',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          CustomBottomNavBar(),
        ],
      ),
    );
  }
}
