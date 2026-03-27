import 'package:flutter/material.dart';
import '../utils/constants.dart';

class GameBoard extends StatelessWidget {
  final double boardSize;
  final List<String> board;
  final Function(int) onTap;

  const GameBoard({
    super.key,
    required this.boardSize,
    required this.board,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: boardSize,
      height: boardSize,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 9,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => onTap(i),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.tile,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Center(
                child: FittedBox(
                  child: Text(
                    board[i],
                    style: const TextStyle(
                      fontSize: 100,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
