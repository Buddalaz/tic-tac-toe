import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ResetButton extends StatelessWidget {
  final VoidCallback onPressed;
  const ResetButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;

    return SizedBox(
      width: shortestSide * 0.5,
      height: shortestSide * 0.12,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: onPressed,
        child: FittedBox(
          child: Text(
            'Reset Game',
            style: TextStyle(fontSize: shortestSide * 0.05),
          ),
        ),
      ),
    );
  }
}
