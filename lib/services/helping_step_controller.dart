import 'package:flutter/material.dart';
import 'package:first_aid/services/guidance_service.dart';
import 'package:first_aid/services/helping_service.dart';
import 'package:first_aid/models/guidanceStep.dart';


class HelpingStepController {
  List<GuidanceStep> allSteps = [];
  
  int currentStep = 0;
  
  void loadSteps(String symptomName, List<String> answers) {
    GuidanceService service = GuidanceService();
    List<Map<String, String>> data = service.getGuidanceSteps(symptomName, answers);
    
    HelpingService helper = HelpingService();
    allSteps = helper.convertToSteps(data);
  }
  
  GuidanceStep? getCurrentStep() {
    if (allSteps.isEmpty) {
      return null;
    }
    return allSteps[currentStep];
  }
  
  void goToNextStep() {
    if (currentStep < allSteps.length - 1) {
      currentStep = currentStep + 1;
    }
  }
  
  bool isLastStep() {
    if (allSteps.isEmpty) {
      return false;
    }
    return currentStep == allSteps.length - 1;
  }
  
  void onDone(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }
 
}
