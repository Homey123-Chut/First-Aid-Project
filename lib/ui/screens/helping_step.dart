import 'package:flutter/material.dart';
import 'package:first_aid/models/guidanceStep.dart';
import 'package:first_aid/services/helping_step_controller.dart';
import 'package:first_aid/ui/widgets/header.dart';
import 'package:first_aid/ui/widgets/buttom.dart';
import 'package:first_aid/ui/widgets/helping_instruction.dart';

// This screen ONLY shows the UI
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
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Get current step
    GuidanceStep? currentStep = controller.getCurrentStep();
    
    // Show loading if no steps
    if (currentStep == null) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    
    // Build the UI
    return Scaffold(
      backgroundColor: const Color(0xFF566ECD),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Header
            const Header(),
            
            // 2. Step number (green)
            StepHeader(stepNumber: currentStep.stepNumber),
            
            // 3. Instruction (grey)
            Expanded(
              child: SingleChildScrollView(
                child: InstructionCard(
                  instruction: currentStep.instruction,
                  imagePath: currentStep.imagePath,
                ),
              ),
            ),
            
            // 4. Buttons
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: controller.isLastStep() 
                  ? Center(
                      child: ActionButton(
                        text: 'Done',
                        onPressed: () {
                          controller.onDone(context);
                        },
                        backgroundColor: const Color(0xFF4CAF50),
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
            ),
            
            // 5. Bottom navigation
            CustomBottomNavBar(),
          ],
        ),
      ),
    );
  }
}
