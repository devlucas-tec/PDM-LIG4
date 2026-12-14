import 'dart:math';
import 'board.dart';

class CpuPlayer {
  final int depth;
  final Random _rng = Random();

  CpuPlayer({this.depth = 4});

  static const int _winScore = 100000;

  static const List<int> _order = [3, 2, 4, 1, 5, 0, 6];

  int chooseMove(Board board) {
    final cols = _order.where(board.canDrop).toList();

    int bestScore = -1 << 30;
    final List<int> bestCols = [];

    for (final c in cols) {
      final next = board.copy();
      next.drop(c, Player.blue);
      final score = _minimax(next, depth - 1, -1 << 30, 1 << 30, false);
      if (score > bestScore) {
        bestScore = score;
        bestCols
          ..clear()
          ..add(c);
      } else if (score == bestScore) {
        bestCols.add(c);
      }
    }
    return bestCols[_rng.nextInt(bestCols.length)];
  }

  int _minimax(Board board, int depth, int alpha, int beta, bool maximizing) {
    final w = board.winner;
    if (w == Player.blue) return _winScore + depth;
    if (w == Player.red) return -_winScore - depth;
    if (board.isFull) return 0;
    if (depth == 0) return _evaluate(board);

    final cols = _order.where(board.canDrop);

    if (maximizing) {
      int best = -1 << 30;
      for (final c in cols) {
        final next = board.copy();
        next.drop(c, Player.blue);
        best = max(best, _minimax(next, depth - 1, alpha, beta, false));
        alpha = max(alpha, best);
        if (alpha >= beta) break;
      }
      return best;
    } else {
      int best = 1 << 30;
      for (final c in cols) {
        final next = board.copy();
        next.drop(c, Player.red);
        best = min(best, _minimax(next, depth - 1, alpha, beta, true));
        beta = min(beta, best);
        if (alpha >= beta) break;
      }
      return best;
    }
  }

  int _evaluate(Board board) {
    int score = 0;

    for (int r = 0; r < Board.rows; r++) {
      if (board.cells[r][3] == Player.blue) score += 3;
      if (board.cells[r][3] == Player.red) score -= 3;
    }

    const dirs = [
      [0, 1],
      [1, 0],
      [1, 1],
      [1, -1],
    ];
    for (int r = 0; r < Board.rows; r++) {
      for (int c = 0; c < Board.cols; c++) {
        for (final d in dirs) {
          final er = r + d[0] * 3;
          final ec = c + d[1] * 3;
          if (er < 0 || er >= Board.rows || ec < 0 || ec >= Board.cols) {
            continue;
          }
          int blue = 0, red = 0;
          for (int i = 0; i < 4; i++) {
            final p = board.cells[r + d[0] * i][c + d[1] * i];
            if (p == Player.blue) blue++;
            if (p == Player.red) red++;
          }
          score += _windowScore(blue, red);
        }
      }
    }
    return score;
  }

  int _windowScore(int blue, int red) {
    if (blue > 0 && red > 0) return 0;
    if (blue == 3) return 5;
    if (blue == 2) return 2;
    if (red == 3) return -6;
    if (red == 2) return -2;
    return 0;
  }
}
