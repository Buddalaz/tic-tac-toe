import 'package:flutter/material.dart';
import 'game_screen.dart';
import '../utils/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "TIC TAC TOE",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 50),
              _button(context, "MULTIPLAYER", false),
              const SizedBox(height: 20),
              _button(context, "PLAY VS COMPUTER", true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _button(BuildContext context, String text, bool isAi) {
    return SizedBox(
      width: 250,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.btnBackGroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => GameScreen(isAiMode: isAi)),
          );
        },
        child: Text(text, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
