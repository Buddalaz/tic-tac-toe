class GameModel {
  List<String> board = List.filled(9, '');
  bool isXTurn = true;
  String winner = '';

  void reset() {
    board = List.filled(9, '');
    isXTurn = true;
    winner = '';
  }
}
