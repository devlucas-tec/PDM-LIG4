import 'package:material_ui/material_ui.dart';
import 'board.dart';
import 'cpu_player.dart';

void main() => runApp(const Lig4App());

enum Difficulty {
  easy('Fácil', 1),
  medium('Médio', 3),
  hard('Difícil', 5);

  const Difficulty(this.label, this.depth);
  final String label;
  final int depth;
}

class Lig4App extends StatelessWidget {
  const Lig4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lig 4',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  Board board = Board();
  Player winner = Player.none;
  List<List<int>> winCells = [];

  Difficulty difficulty = Difficulty.medium;
  late CpuPlayer cpu = CpuPlayer(depth: difficulty.depth);

  bool cpuThinking = false;
  int _gameId = 0;

  int humanWins = 0;
  int cpuWins = 0;

  int? lastRow;
  int? lastCol;
  int moveId = 0;

  bool get _gameOver => winner != Player.none || board.isFull;

  void _place(int col, Player p) {
    lastRow = board.drop(col, p);
    lastCol = col;
    moveId++;
    winner = board.winner;
    winCells = winner == Player.none ? [] : board.winningCells;
    if (winner == Player.red) humanWins++;
    if (winner == Player.blue) cpuWins++;
  }

  Future<void> _onColumnTap(int col) async {
    if (cpuThinking || _gameOver || !board.canDrop(col)) return;

    setState(() => _place(col, Player.red));
    if (_gameOver) return;

    final id = _gameId;
    setState(() => cpuThinking = true);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted || id != _gameId) return;

    setState(() {
      _place(cpu.chooseMove(board), Player.blue);
      cpuThinking = false;
    });
  }

  void _newGame() {
    setState(() {
      _gameId++;
      cpuThinking = false;
      board = Board();
      winner = Player.none;
      winCells = [];
      lastRow = null;
      lastCol = null;
    });
  }

  void _setDifficulty(Difficulty d) {
    if (d == difficulty) return;
    difficulty = d;
    cpu = CpuPlayer(depth: d.depth);
    _newGame();
  }

  String get _status {
    if (winner == Player.red) return 'Você venceu!';
    if (winner == Player.blue) return 'A CPU venceu!';
    if (board.isFull) return 'Empate!';
    if (cpuThinking) return 'CPU pensando...';
    return 'Sua vez (vermelho)';
  }

  Color _colorOf(Player p) {
    switch (p) {
      case Player.red:
        return Colors.red;
      case Player.blue:
        return Colors.lightBlueAccent;
      case Player.none:
        return Colors.white;
    }
  }

  Widget _cell(int r, int c) {
    final p = board.cells[r][c];
    final isLast = r == lastRow && c == lastCol;
    final isWin = winCells.any((w) => w[0] == r && w[1] == c);

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onColumnTap(c),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: LayoutBuilder(
            builder: (context, cons) {
              final hole = Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              );
              if (p == Player.none) return hole;

              Widget disc = Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _colorOf(p),
                  border: isWin
                      ? Border.all(color: Colors.yellowAccent, width: 4)
                      : null,
                ),
              );

              if (isLast) {
                final cellHeight = cons.maxHeight + 6;
                disc = TweenAnimationBuilder<double>(
                  key: ValueKey(moveId),
                  tween: Tween(begin: 1.0, end: 0.0),
                  duration: Duration(milliseconds: 300 + 80 * r),
                  curve: Curves.bounceOut,
                  child: disc,
                  builder: (context, v, child) => Transform.translate(
                    offset: Offset(0, -v * (r + 1) * cellHeight),
                    child: child,
                  ),
                );
              }

              return Stack(fit: StackFit.expand, children: [hole, disc]);
            },
          ),
        ),
      ),
    );
  }

  Widget _scoreCard(String label, int wins, Color color) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(radius: 8, backgroundColor: color),
                  const SizedBox(width: 8),
                  Text(label),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '$wins',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lig 4'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<Difficulty>(
                  segments: [
                    for (final d in Difficulty.values)
                      ButtonSegment(value: d, label: Text(d.label)),
                  ],
                  selected: {difficulty},
                  onSelectionChanged: (s) => _setDifficulty(s.first),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _scoreCard('Você', humanWins, Colors.red),
                    _scoreCard('CPU', cpuWins, Colors.lightBlueAccent),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _status,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: _gameOver ? FontWeight.bold : null,
                      ),
                ),
                const SizedBox(height: 16),
                AspectRatio(
                  aspectRatio: Board.cols / Board.rows,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A237E),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Column(
                        children: [
                          for (int r = 0; r < Board.rows; r++)
                            Expanded(
                              child: Row(
                                children: [
                                  for (int c = 0; c < Board.cols; c++)
                                    _cell(r, c),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _newGame,
                  child: const Text('Nova partida'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
