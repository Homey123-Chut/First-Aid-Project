import 'package:first_aid/models/guidanceStep.dart';

class HelpingService {
  
  List<GuidanceStep> convertToSteps(List<Map<String, String>> stepsData) {
    List<GuidanceStep> steps = [];
    
    for (int i = 0; i < stepsData.length; i++) {
      
      int stepNum;
      if (stepsData[i]['stepNumber'] != null) {
        stepNum = int.tryParse(stepsData[i]['stepNumber']!) ?? (i + 1);
      } else {
        stepNum = i + 1;
      }
      
      steps.add(
        GuidanceStep(
          stepNumber: stepNum,
          instruction: stepsData[i]['instruction'] ?? '',
          imagePath: stepsData[i]['imagePath'], 
        ),
      );
    }
    
    return steps;
  }
 
}
