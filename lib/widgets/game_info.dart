import 'package:flutter/material.dart';
import '../models/game_model.dart';

class GameInfo extends StatelessWidget {
  final GameModel game;
  const GameInfo({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    double fontSize = shortestSide * 0.07;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        game.winner.isEmpty
            ? "Turn: ${game.isXTurn ? 'X' : 'O'}"
            : "Winner: ${game.winner} 🎉",
        style: TextStyle(
          fontSize: fontSize,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
