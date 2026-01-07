import '../models/question.dart';

final Map<String, List<Question>> questionsBySymptom = {
  'choking': chokingQuestions,
  'bleeding': bleedingQuestions,
  'burns': burnsQuestions,
  'fever': feverQuestions,
  'fainting': faintingQuestions,
  'drowning': drowningQuestions,
  'snakeBite': snakeBiteQuestions,
  'insectBite': insectBiteQuestions,
};

final List<Question> chokingQuestions = [
  Question(
    questionId: 1,
    title: "Is the person able to speak or cough?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 2,
    title: "Is the person having difficulty breathing or making no sound?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 3,
    title: "Is the person conscious and responsive?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 4,
    title: "Is the person an adult, child, or baby?",
    choices: ["Adult", "Child", "Baby"],
    selectedChoice: "Adult",
  ),
  Question(
    questionId: 5,
    title: "Is the person staying alone?",
    choices: ["Yes", "No"],
    selectedChoice: "No",
  ),
];

final List<Question> bleedingQuestions = [
  Question(
    questionId: 1,
    title: "Is the bleeding severe?",
    choices: ["Yes", "No", "Moderate"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 2,
    title: "Can you see the wound clearly?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 3,
    title: "Is there any object embedded in the wound?",
    choices: ["Yes", "No"],
    selectedChoice: "No",
  ),
  Question(
    questionId: 4,
    title: "Is the person showing signs of shock?",
    choices: ["Yes", "No", "Not sure"],
    selectedChoice: "No",
  ),
  Question(
    questionId: 5,
    title: "Have you applied direct pressure to the wound?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
];

final List<Question> burnsQuestions = [
  Question(
    questionId: 1,
    title: "What caused the burn?",
    choices: ["Heat", "Chemical", "Electrical", "Sun"],
    selectedChoice: "Heat",
  ),
  Question(
    questionId: 2,
    title: "How large is the burned area?",
    choices: ["Small (coin size)", "Medium (hand size)", "Large (bigger than hand)"],
    selectedChoice: "Small (coin size)",
  ),
  Question(
    questionId: 3,
    title: "Are there blisters on the burn?",
    choices: ["Yes", "No"],
    selectedChoice: "No",
  ),
  Question(
    questionId: 4,
    title: "Is the person in severe pain?",
    choices: ["Yes", "No", "Moderate pain"],
    selectedChoice: "Moderate pain",
  ),
  Question(
    questionId: 5,
    title: "Have you cooled the burn with water?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
];

final List<Question> feverQuestions = [
  Question(
    questionId: 1,
    title: "What is the person's temperature?",
    choices: ["Below 38°C", "38-39°C", "Above 39°C"],
    selectedChoice: "38-39°C",
  ),
  Question(
    questionId: 2,
    title: "Is the person experiencing chills or shivering?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 3,
    title: "Is the person sweating heavily?",
    choices: ["Yes", "No", "Slightly"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 4,
    title: "Is the person experiencing headache or body aches?",
    choices: ["Yes", "No", "Mild"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 5,
    title: "Has the person taken any fever-reducing medication?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
];

final List<Question> faintingQuestions = [
  Question(
    questionId: 1,
    title: "Is the person conscious now?",
    choices: ["Yes", "No", "Partially"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 2,
    title: "Is the person breathing normally?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 3,
    title: "Is the person lying down in a safe position?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 4,
    title: "Did the person hit their head when falling?",
    choices: ["Yes", "No", "Not sure"],
    selectedChoice: "No",
  ),
  Question(
    questionId: 5,
    title: "Has the person regained consciousness?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
];

final List<Question> drowningQuestions = [
  Question(
    questionId: 1,
    title: "Is the person out of the water?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 2,
    title: "Is the person breathing?",
    choices: ["Yes", "No", "Weakly"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 3,
    title: "Is the person conscious and responsive?",
    choices: ["Yes", "No", "Partially"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 4,
    title: "Has someone called emergency services?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 5,
    title: "Is the person coughing up water?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
];

final List<Question> snakeBiteQuestions = [
  Question(
    questionId: 1,
    title: "Can you see bite marks?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 2,
    title: "Is the bite area swelling?",
    choices: ["Yes", "No", "Slightly"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 3,
    title: "Is the person experiencing pain at the bite site?",
    choices: ["Yes", "No", "Severe"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 4,
    title: "Has the affected limb been immobilized?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 5,
    title: "Has emergency medical help been called?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
];

final List<Question> insectBiteQuestions = [
  Question(
    questionId: 1,
    title: "Is there visible redness or swelling?",
    choices: ["Yes", "No", "Slightly"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 2,
    title: "Is the person experiencing itching?",
    choices: ["Yes", "No", "Severe"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 3,
    title: "Is there any difficulty breathing or swelling of face/throat?",
    choices: ["Yes", "No"],
    selectedChoice: "No",
  ),
  Question(
    questionId: 4,
    title: "Has the stinger been removed (if present)?",
    choices: ["Yes", "No", "No stinger"],
    selectedChoice: "Yes",
  ),
  Question(
    questionId: 5,
    title: "Has the bite area been cleaned and cooled?",
    choices: ["Yes", "No"],
    selectedChoice: "Yes",
  ),
];

List<Question> getQuestionsForSymptom(String symptomKey) {
  return questionsBySymptom[symptomKey] ?? [];
}
