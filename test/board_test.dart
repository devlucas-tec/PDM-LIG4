import 'package:flutter_test/flutter_test.dart';
import 'package:lig4/board.dart';

void main() {
  test('ficha cai na linha mais baixa', () {
    final b = Board();
    expect(b.drop(0, Player.red), 5);
    expect(b.drop(0, Player.blue), 4);
  });

  test('vitória horizontal', () {
    final b = Board();
    for (int c = 0; c < 4; c++) {
      b.drop(c, Player.red);
    }
    expect(b.winner, Player.red);
  });

  test('vitória vertical', () {
    final b = Board();
    for (int i = 0; i < 4; i++) {
      b.drop(2, Player.blue);
    }
    expect(b.winner, Player.blue);
  });

  test('vitória diagonal', () {
    final b = Board();
    b.drop(0, Player.red);
    b.drop(1, Player.blue);
    b.drop(1, Player.red);
    b.drop(2, Player.blue);
    b.drop(2, Player.blue);
    b.drop(2, Player.red);
    b.drop(3, Player.blue);
    b.drop(3, Player.blue);
    b.drop(3, Player.blue);
    b.drop(3, Player.red);
    expect(b.winner, Player.red);
  });

  test('coluna cheia não aceita ficha', () {
    final b = Board();
    for (int i = 0; i < 6; i++) {
      b.drop(0, Player.red);
    }
    expect(b.canDrop(0), false);
    expect(b.drop(0, Player.blue), null);
  });

    test('winningCells devolve as 4 casas vencedoras', () {
    final b = Board();
    for (int c = 1; c <= 4; c++) {
      b.drop(c, Player.blue);
    }
    expect(b.winningCells.length, 4);
    expect(b.winningCells.every((w) => w[0] == 5), true);
  });
}
