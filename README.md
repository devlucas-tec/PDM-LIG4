# Lig 4 (Connect Four) - Flutter

- **Instituição:** IFPB — Campus Esperança (CST em Análise e Desenvolvimento de Sistemas)
- **Disciplina:** Programação para Dispositivos Móveis — Prof. André Atanasio
- **Equipe:** Lucas Barbosa Graciano, Pedro Pereira e Valdenio Pantaleao dos Santos

Jogo de Lig 4 contra a CPU para Android, feito em Flutter (Dart).

## Como rodar

Requisitos: Flutter 3.50 ou mais novo (Dart 3.14.3+) e um emulador ou celular Android.

    flutter pub get
    flutter run

## Testes

    flutter test

## Estrutura

- `lib/board.dart`: tabuleiro, queda da ficha, vitória e empate
- `lib/cpu_player.dart`: CPU com Minimax e poda alfa-beta
- `lib/main.dart`: tela, placar, níveis de dificuldade e animações

## Funcionalidades

- Humano (vermelho) começa; CPU (azul)
- Detecção de vitória (horizontal, vertical, diagonais) e empate
- Placar de vitórias de cada jogador
- Três níveis de dificuldade (Fácil, Médio, Difícil)

## Quem fez o quê

| Parte | Responsável |
|---|---|
| Estrutura do projeto | Lucas |
| `lib/board.dart` e testes | Pedro |
| `lib/cpu_player.dart` e testes | Lucas |
| `lib/main.dart` (tela) | Valdenio |
