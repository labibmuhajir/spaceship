import 'package:flame/flame.dart';
import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:spaceship/screen/game_over.dart';
import 'package:spaceship/screen/main_menu.dart';
import 'package:spaceship/spaceship_game.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Flame.device.fullScreen();

  final game = SpaceshipGame();
  game.pauseEngine();

  runApp(
    GameWidget(
      game: game,
      initialActiveOverlays: const [MainMenu.id],
      overlayBuilderMap: {
        MainMenu.id: (context, _) => MainMenu(
              onTap: game.startGame,
            ),
        GameOver.id: (context, _) => GameOver(
              onRestart: game.restart,
              score: game.getScore(),
            )
      },
    ),
  );
}
