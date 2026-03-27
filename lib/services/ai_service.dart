import 'dart:math';

class AiService {
  int getMove(List<String> board) {
    List<int> empty = [];
    for (int i = 0; i < board.length; i++) {
      if (board[i] == '') empty.add(i);
    }
    return empty[Random().nextInt(empty.length)];
  }
}
