import 'package:flutter/material.dart';

class MicButton extends StatelessWidget {
  final bool isListening;
  final VoidCallback onPressed;

  const MicButton({
    super.key,
    required this.isListening,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isListening ? Colors.red.shade700 : const Color(0xFF1B5E20),
          boxShadow: [
            BoxShadow(
              color: (isListening ? Colors.red : const Color(0xFF1B5E20)).withValues(alpha: 0.35),
              blurRadius: isListening ? 18 : 8,
              spreadRadius: isListening ? 4 : 1,
            ),
          ],
        ),
        child: Icon(
          isListening ? Icons.stop_rounded : Icons.mic_rounded,
          color: Colors.white,
          size: 34,
        ),
      ),
    );
  }
}
