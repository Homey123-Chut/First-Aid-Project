import 'package:flutter/material.dart';
import 'package:first_aid/services/helping_step_controller.dart';
import 'package:first_aid/ui/widgets/helping_instruction.dart';
import 'package:first_aid/ui/widgets/header.dart';
import 'package:first_aid/ui/widgets/buttom.dart';
import 'package:first_aid/models/guidanceStep.dart';
import 'package:first_aid/ui/screens/bravo_screen.dart';
import 'package:first_aid/ui/screens/emergency_screen.dart';

class HelpingStepScreen extends StatefulWidget {
  final String symptomName;
  final List<String> answers;

  const HelpingStepScreen({
    super.key,
    required this.symptomName,
    required this.answers,
  });

  @override
  State<HelpingStepScreen> createState() => _HelpingStepScreenState();
}

class _HelpingStepScreenState extends State<HelpingStepScreen> {
  final HelpingStepController controller = HelpingStepController();

  @override
  void initState() {
    super.initState();
    
    controller.loadSteps(widget.symptomName, widget.answers);
  }

  void goToBravo() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BravoScreen(),
      ),
    );
  }

  void goToEmergency() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EmergencyScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    GuidanceStep? currentStep = controller.getCurrentStep();

    return Scaffold(
      backgroundColor: const Color(0xFF566ECD),
      body: Column(
        children: [
          
          const Header(),
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  StepHeader(stepNumber: currentStep?.stepNumber ?? 0),
                  
                  const SizedBox(height: 20),
                 
                  InstructionCard(
                    instruction: currentStep?.instruction ?? '',
                    imagePath: currentStep?.imagePath ?? '',
                  ),
                  
                  const SizedBox(height: 40),
                  
                  controller.isLastStep()
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: ActionButton(
                                    text: 'Done',
                                    onPressed: goToBravo,
                                    backgroundColor: const Color(0xFF4CAF50),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: ActionButton(
                                    text: 'Call',
                                    onPressed: goToEmergency,
                                    backgroundColor: Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Center(
                          child: ActionButton(
                            text: 'Next',
                            onPressed: () {
                              setState(() {
                                controller.goToNextStep();
                              });
                            },
                            backgroundColor: Colors.red,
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
