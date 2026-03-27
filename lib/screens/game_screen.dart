import 'package:flutter/material.dart';
import '../models/game_model.dart';
import '../services/ai_service.dart';
import '../utils/constants.dart';
import '../widgets/game_board.dart';
import '../widgets/game_info.dart';
import '../widgets/reset_button.dart';

class GameScreen extends StatefulWidget {
  final bool isAiMode;
  const GameScreen({super.key, required this.isAiMode});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GameModel game = GameModel();
  final AiService ai = AiService();

  void handleTap(int index) {
    if (game.board[index] != '' || game.winner.isNotEmpty) return;

    setState(() {
      game.board[index] = game.isXTurn ? 'X' : 'O';
      game.isXTurn = !game.isXTurn;
      checkWinner();
    });

    if (widget.isAiMode && !game.isXTurn && game.winner.isEmpty) {
      Future.delayed(const Duration(milliseconds: 400), aiMove);
    }
  }

  void aiMove() {
    int move = ai.getMove(game.board);
    setState(() {
      game.board[move] = 'O';
      game.isXTurn = true;
      checkWinner();
    });
  }

  void checkWinner() {
    const winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var p in winPatterns) {
      if (game.board[p[0]] != '' &&
          game.board[p[0]] == game.board[p[1]] &&
          game.board[p[1]] == game.board[p[2]]) {
        game.winner = game.board[p[0]];
        showGameOver("${game.winner} Wins 🎉");
        return;
      }
    }

    if (!game.board.contains('')) {
      showGameOver("Draw 🤝");
    }
  }

  void showGameOver(String msg) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Game Over"),
        content: Text(msg),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        actions: [
          SizedBox(
            width: double.infinity, // take full width
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // LEFT BUTTON
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // close dialog
                    setState(() => game.reset());
                  },
                  child: const Text("Play Again"),
                ),

                // RIGHT BUTTON
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // close dialog
                    Navigator.pop(context); // exit to home screen
                  },
                  child: const Text("Exit"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double boardSize = size.shortestSide * 0.85;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("TIC TAC TOE"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[800],
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GameInfo(game: game),
            Center(
              child: GameBoard(
                boardSize: boardSize,
                board: game.board,
                onTap: handleTap,
              ),
            ),
            ResetButton(onPressed: () => setState(() => game.reset())),
          ],
        ),
      ),
    );
  }
}
