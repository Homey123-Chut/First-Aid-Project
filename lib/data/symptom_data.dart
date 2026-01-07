import 'package:first_aid/models/firstAidCategory.dart';

final List<FirstAidCategory> bodyHealthCategories = [
  FirstAidCategory(
    id: 1, 
    title: 'Choking', 
    imagePath: 'assets/choking.png',
    description: 'Choking is a partial or complete blockage of a person\'s airway. It is a common cause of breathing emergencies, especially in young children.',
    symptomKey: 'choking',
  ),
  FirstAidCategory(
    id: 2, 
    title: 'Bleeding', 
    imagePath: 'assets/bleeding.png',
    description: 'Bleeding occurs when blood escapes from blood vessels. Severe bleeding can be life-threatening and requires immediate first aid.',
    symptomKey: 'bleeding',
  ),
  FirstAidCategory(
    id: 3, 
    title: 'Burn', 
    imagePath: 'assets/burn.png',
    description: 'Burns are injuries to tissues caused by heat, chemicals, electricity, or radiation. They can range from minor to severe.',
    symptomKey: 'burns',
  ),
  FirstAidCategory(
    id: 4, 
    title: 'Fever', 
    imagePath: 'assets/fever.png',
    description: 'Fever is a temporary increase in body temperature, often due to an illness. It is a sign that your body is fighting an infection.',
    symptomKey: 'fever',
  ),
  FirstAidCategory(
    id: 5, 
    title: 'Frainting', 
    imagePath: 'assets/frainting.png',
    description: 'Fainting is a temporary loss of consciousness caused by a lack of blood flow to the brain. It usually lasts only a few seconds or minutes.',
    symptomKey: 'fainting',
  ),
];

final List<FirstAidCategory> environmentCategories = [
  FirstAidCategory(
    id: 6, 
    title: 'Drowning', 
    imagePath: 'assets/drowning.jpg',
    description: 'Drowning occurs when a person cannot breathe because they are submerged in water. Immediate action is critical to save a life.',
    symptomKey: 'drowning',
  ),
  FirstAidCategory(
    id: 7, 
    title: 'Snake Bite', 
    imagePath: 'assets/snake_bite.jpg',
    description: 'Snake bites can be dangerous depending on the type of snake. It is important to stay calm and seek medical help immediately.',
    symptomKey: 'snakeBite',
  ),
  FirstAidCategory(
    id: 8, 
    title: 'Insect Bite', 
    imagePath: 'assets/insect_bite.jpg',
    description: 'Insect bites can cause pain, swelling, and allergic reactions. Most are harmless but some may require medical attention.',
    symptomKey: 'insectBite',
  ),
];
