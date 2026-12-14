# Lig 4 (Connect Four) - Flutter

- **Instituição:** IFPB — Campus Esperança (CST em Análise e Desenvolvimento de Sistemas)
- **Disciplina:** Programação para Dispositivos Móveis — Prof. André Atanasio
- **Equipe:** Lucas Barbosa Graciano, Pedro Pereira e Valdenio Pantaleao dos Santos

Jogo de Lig 4 contra a CPU para Android, feito em Flutter (Dart).

| Partida em andamento | Fim de jogo |
|---|---|
| <img src="docs/prints/partida.png" alt="Partida em andamento, na vez do humano" width="260"> | <img src="docs/prints/fim-de-jogo.png" alt="Vitória da CPU, com as 4 fichas destacadas" width="260"> |

## Como rodar

Requisitos: Flutter 3.50 ou mais novo (Dart 3.14.3+) e um emulador ou celular Android.

    git clone https://github.com/devlucas-tec/PDM-LIG4.git
    cd PDM-LIG4
    flutter pub get
    flutter run

## Gerar e instalar o APK

    flutter build apk

O arquivo sai em `build/app/outputs/flutter-apk/app-release.apk`. Para instalar, abra o arquivo no celular e permita a instalação de fontes desconhecidas, ou arraste para um emulador aberto.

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
