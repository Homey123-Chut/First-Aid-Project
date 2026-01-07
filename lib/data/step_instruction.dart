class StepInstructionData {
  static List<Map<String, String>> adultChokingSteps = [
    {
      'stepNumber': '1',
      'instruction': 'Stay calm and tell the person you are going to help.',
    },
    {
      'stepNumber': '2',
      'instruction': '''Give 5 Back Blows

• Stand behind the person.
• Lean them forward.
• Hit 5 times between the shoulder blades with your hand.

Give 5 Abdominal Thrusts

• Stand behind the person.
• Place your fist just above the belly button.
• Pull inward and upward 5 times.
• Practice follow these images''',
      'imagePath': '/assets/step2.png'
    },
    {
      'stepNumber': '3',
      'instruction': 'Repeat 5 back blows and 5 thrusts until the object comes out.',
    },
    {
      'stepNumber': '4',
      'instruction': '''After the Object Comes Out

• Check breathing
• Help the person sit and rest.
• See a doctor if needed.''',
    },
  ];

  static List<Map<String, String>> childChokingSteps = [
    {
      'stepNumber': '1',
      'instruction': 'Stay calm and tell the child you are going to help them.',
    },
    {
      'stepNumber': '2',
      'instruction': 'Have someone call emergency services while you help.',
    },
    {
      'stepNumber': '3',
      'instruction': '''Give 5 Back Blows (for Child)

• Stand or kneel behind the child.
• Lean them forward.
• Give 5 firm back blows between the shoulder blades.''',
    },
    {
      'stepNumber': '4',
      'instruction': '''Give 5 Abdominal Thrusts (Modified for Child)

• Kneel behind the child.
• Place fist above navel (below ribs).
• Give 5 quick upward thrusts with less force than for adults.''',
    },
    {
      'stepNumber': '5',
      'instruction': 'Repeat 5 back blows and 5 thrusts until the object comes out.',
    },
    {
      'stepNumber': '6',
      'instruction': '''After the Object Comes Out

• Check breathing
• Help the child sit and rest.
• Take the child to a doctor for examination.''',
    },
  ];

  static List<Map<String, String>> babyChokingSteps = [
    {
      'stepNumber': '1',
      'instruction': '''Position the Baby

• Sit down and hold the baby face-down on your forearm.
• Support head and jaw with your hand.
• Keep the head lower than the chest.''',
    },
    {
      'stepNumber': '2',
      'instruction': '''Give 5 Back Blows

• Give 5 firm but gentle back blows.
• Hit between the shoulder blades.
• Use the heel of your hand.''',
    },
    {
      'stepNumber': '3',
      'instruction': '''Turn the Baby Face-Up

• Turn the baby face-up on your other forearm.
• Keep the head lower than the chest.''',
    },
    {
      'stepNumber': '4',
      'instruction': '''Give 5 Chest Thrusts

• Use 2 fingers in the center of the chest.
• Just below the nipple line.
• Push down about 1.5 inches.''',
    },
    {
      'stepNumber': '5',
      'instruction': '''Check and Repeat

• Look in the mouth for the object.
• If visible and accessible, remove it.
• Never do a blind finger sweep.
• Continue alternating back blows and chest thrusts.''',
    },
    {
      'stepNumber': '6',
      'instruction': '''Emergency Help

• If the baby becomes unconscious, call 911 immediately.
• Start infant CPR if needed.''',
    },
  ];

  static List<Map<String, String>> unconsciousChokingSteps = [
    {
      'stepNumber': '1',
      'instruction': 'EMERGENCY: Call 911 immediately! This is a life-threatening emergency.',
    },
    {
      'stepNumber': '2',
      'instruction': '''Position the Person

• Lay the person flat on their back.
• Use a firm surface.''',
    },
    {
      'stepNumber': '3',
      'instruction': '''Begin CPR - Chest Compressions

• Start chest compressions immediately.
• For adults: 30 compressions.
• Push at least 2 inches deep in the center of the chest.''',
    },
    {
      'stepNumber': '4',
      'instruction': '''Check Mouth

• After 30 compressions, open the mouth.
• Look for the object.
• Remove it only if clearly visible.''',
    },
    {
      'stepNumber': '5',
      'instruction': '''Give 2 Rescue Breaths

• Give 2 rescue breaths.
• If air doesn't go in, reposition head and try again.''',
    },
    {
      'stepNumber': '6',
      'instruction': '''Continue CPR

• Continue cycles of 30 compressions and 2 breaths.
• Continue until help arrives or the person responds.''',
    },
  ];

  static List<Map<String, String>> mildChokingSteps = [
    {
      'stepNumber': '1',
      'instruction': 'This is mild choking - the person can still speak, cough, or breathe.',
    },
    {
      'stepNumber': '2',
      'instruction': '''Encourage Coughing

• Tell the person to keep coughing forcefully.
• This is the body's natural way to clear the airway.''',
    },
    {
      'stepNumber': '3',
      'instruction': '''Stay With Them

• Stay with the person and monitor their condition closely.
• Do not slap their back or interfere with their coughing.''',
    },
    {
      'stepNumber': '4',
      'instruction': '''Be Ready

• If coughing stops working and breathing becomes more difficult.
• Prepare to perform choking first aid (back blows and abdominal thrusts).''',
    },
    {
      'stepNumber': '5',
      'instruction': '''Seek Medical Advice

• Even if the object is coughed up.
• Consider calling a doctor if there are concerns about injury.''',
    },
  ];

  static List<Map<String, String>> aloneChokingSteps = [
    {
      'stepNumber': '1',
      'instruction': '''Stay Calm and Find Help

Stay calm and find the person near you to help. If you are stayed alone, you follow these steps.''',
    },
    {
      'stepNumber': '2',
      'instruction': '''Use a Firm Object

If needed, press your upper abdomen against a chair, table, or counter edge. Push inward and upward sharply.''',
      'imagePath': '/assets/step.png'
    },
    {
      'stepNumber': '3',
      'instruction': '''Repeat

Repeat thrusts until the object comes out or help arrives.''',
    },
    {
      'stepNumber': '4',
      'instruction': '''After the Object Comes Out

Breathe slowly and rest. Seek medical attention even if you feel better.''',
    },
  ];
}
