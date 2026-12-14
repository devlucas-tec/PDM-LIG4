import 'package:flutter_test/flutter_test.dart';
import 'package:lig4/board.dart';
import 'package:lig4/cpu_player.dart';

void main() {
  test('CPU fecha o 4 quando pode ganhar', () {
    final b = Board();
    for (int c = 0; c < 3; c++) {
      b.drop(c, Player.blue);
    }
    b.drop(6, Player.red);
    b.drop(6, Player.red);
    expect(CpuPlayer().chooseMove(b), 3);
  });

  test('CPU bloqueia o humano', () {
    final b = Board();
    for (int c = 0; c < 3; c++) {
      b.drop(c, Player.red);
    }
    b.drop(6, Player.blue);
    expect(CpuPlayer().chooseMove(b), 3);
  });
}
