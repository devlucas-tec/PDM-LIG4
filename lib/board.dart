enum Player { none, red, blue }

class Board {
  static const int rows = 6;
  static const int cols = 7;

  final List<List<Player>> cells;

  Board() : cells = List.generate(rows, (_) => List.filled(cols, Player.none));

  Board._copy(this.cells);

  Board copy() => Board._copy(cells.map((r) => List<Player>.from(r)).toList());

  bool canDrop(int col) => cells[0][col] == Player.none;

  List<int> get validColumns =>
      [for (int c = 0; c < cols; c++) if (canDrop(c)) c];

  bool get isFull => validColumns.isEmpty;

  int? drop(int col, Player player) {
    for (int r = rows - 1; r >= 0; r--) {
      if (cells[r][col] == Player.none) {
        cells[r][col] = player;
        return r;
      }
    }
    return null;
  }

  List<int>? _scan() {
    const dirs = [
      [0, 1],
      [1, 0],
      [1, 1],
      [1, -1],
    ];
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final p = cells[r][c];
        if (p == Player.none) continue;
        for (final d in dirs) {
          int count = 1;
          while (count < 4) {
            final nr = r + d[0] * count;
            final nc = c + d[1] * count;
            if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) break;
            if (cells[nr][nc] != p) break;
            count++;
          }
          if (count == 4) return [r, c, d[0], d[1]];
        }
      }
    }
    return null;
  }

  Player get winner {
    final s = _scan();
    return s == null ? Player.none : cells[s[0]][s[1]];
  }

  List<List<int>> get winningCells {
    final s = _scan();
    if (s == null) return [];
    return [
      for (int i = 0; i < 4; i++) [s[0] + s[2] * i, s[1] + s[3] * i],
    ];
  }
}
