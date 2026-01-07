import 'package:flutter/material.dart';
import 'package:first_aid/ui/screens/helping_step_screen.dart';
import 'package:first_aid/ui/widgets/buttom.dart';

class StartHelpingScreen extends StatefulWidget {
  final String symptomName;
  final List<String> answers;
  final String imagePath;

  const StartHelpingScreen({
    super.key,
    required this.symptomName,
    required this.answers,
    required this.imagePath,
  });

  @override
  State<StartHelpingScreen> createState() => _StartHelpingScreenState();
}

class _StartHelpingScreenState extends State<StartHelpingScreen> {
  void goBack(BuildContext context) {
    Navigator.pop(context);
  }

  void getStarted() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HelpingStepScreen(
          symptomName: widget.symptomName,
          answers: widget.answers,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 30,
            color: Colors.black,
          ),
          onPressed: () => goBack(context),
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
                    color: const Color(0xFFFFB3BA),
                    child: Image.asset(
                      widget.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.medical_services,
                            size: 100,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    widget.symptomName,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A237E),
                    ),
                  ),

                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 197, 196, 196),
                    ),
                    child: const Center(
                      child: Text(
                        'Let Started to help',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 25,
                          color: Color(0xFF1A237E),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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
                      onPressed: getStarted,
                      child: const Text(
                        'Get Started',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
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
