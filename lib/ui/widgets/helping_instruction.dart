import 'package:flutter/material.dart';

class StepHeader extends StatelessWidget {
  final int stepNumber;

  const StepHeader({
    super.key,
    required this.stepNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: const Color(0xFF4CAF50),
      child: Center(
        child: Text(
          'Step $stepNumber',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class InstructionCard extends StatelessWidget {
  final String instruction;
  final String? imagePath;

  const InstructionCard({
    super.key,
    required this.instruction,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      color: Colors.grey[300],
      child: Column(
        children: [
          Text(
            instruction,
            style: const TextStyle(
              color: Color(0xFF1A237E),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (imagePath != null) ...[
            const SizedBox(height: 20),
            Image.asset(
              imagePath!,
              height: 200,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 200,
                  color: Colors.grey[400],
                  child: const Center(
                    child: Icon(
                      Icons.image,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;

  const ActionButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? Colors.red,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

