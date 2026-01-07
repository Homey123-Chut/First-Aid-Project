import 'package:first_aid/data/step_instruction.dart';

class GuidanceService {
  
  List<Map<String, String>> getGuidanceSteps(String symptomName, List<String> answers) {
    if (symptomName.toLowerCase() == 'choking') {
      return _getChokingGuidance(answers);
    }
   
    return [];
  }

  
  List<Map<String, String>> _getChokingGuidance(List<String> answers) {
   
    if (answers.length != 5) {
      return [
        {
          'title': 'Error',
          'instruction': 'Incomplete questionnaire. Please start over.'
        }
      ];
    }

    String speakOrCough = answers[0]; 
    String difficultyBreathing = answers[1]; 
    String conscious = answers[2]; 
    String ageGroup = answers[3]; 
    String stayingAlone = answers[4]; 

    if (speakOrCough == "Yes" && 
        difficultyBreathing == "Yes" && 
        conscious == "Yes" && 
        ageGroup == "Adult" && 
        stayingAlone == "No") {
      return _getAdultChokingSteps();
    }
    
    if (conscious == "Yes" && ageGroup == "Child") {
      return _getChildChokingSteps();
    }
   
    if (conscious == "Yes" && ageGroup == "Baby") {
      return _getBabyChokingSteps();
    }
    
    if (conscious == "No") {
      return _getUnconsciousChokingSteps(ageGroup);
    }
  
    if (speakOrCough == "Yes" && difficultyBreathing == "No") {
      return _getMildChokingSteps();
    }

    if (stayingAlone == "Yes") {
      return _getAloneChokingSteps(ageGroup);
    }

    return _getAdultChokingSteps();
  }

  List<Map<String, String>> _getAdultChokingSteps() {
    return StepInstructionData.adultChokingSteps;
  }

  List<Map<String, String>> _getChildChokingSteps() {
    return StepInstructionData.childChokingSteps;
  }

  List<Map<String, String>> _getBabyChokingSteps() {
    return StepInstructionData.babyChokingSteps;
  }

  List<Map<String, String>> _getUnconsciousChokingSteps(String ageGroup) {
    return StepInstructionData.unconsciousChokingSteps;
  }

  List<Map<String, String>> _getMildChokingSteps() {
    return StepInstructionData.mildChokingSteps;
  }

  List<Map<String, String>> _getAloneChokingSteps(String ageGroup) {
    return StepInstructionData.aloneChokingSteps;
  }
}
