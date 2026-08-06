import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/experimental.dart';
import 'package:flame/game.dart';
import 'package:flame/palette.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/material.dart';
import 'package:spaceship/assets.dart';
import 'package:spaceship/component/asteroid.dart';
import 'package:spaceship/component/spaceship.dart';
import 'package:spaceship/screen/game_over.dart';
import 'package:spaceship/screen/main_menu.dart';

class SpaceshipGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  int _playerScore = 0;
  late final Spaceship spaceship;
  late final TextComponent scoreText;

  @override
  FutureOr<void> onLoad() async {
    final joystick = _createJoystick();
    spaceship = Spaceship(joystick);
    final asteroids = _createAsteroids();
    scoreText = _createScore();
    await _createParallaxBackground();

    await addAll([
      asteroids,
      spaceship,
      joystick,
      scoreText,
    ]);
  }

  @override
  void update(double dt) {
    scoreText.text = "Score: $_playerScore";
    super.update(dt);
  }

  @override
  void onTapDown(TapDownEvent event) {
    spaceship.fire();
    super.onTapDown(event);
  }

  JoystickComponent _createJoystick() {
    final knobPain = BasicPalette.lightGray.withAlpha(200).paint();
    final backgroundPaint = BasicPalette.lightGray.withAlpha(50).paint();

    final joystick = JoystickComponent(
      knob: CircleComponent(radius: 25, paint: knobPain),
      background: CircleComponent(radius: 50, paint: backgroundPaint),
      margin: const EdgeInsets.only(left: 24, bottom: 24),
    );

    return joystick;
  }

  void addPlayerScore() {
    _playerScore += 1;
  }

  void reduceScore() {
    _playerScore -= 1;
  }

  TextComponent _createScore() {
    final text = TextComponent(
      position: Vector2(size.x / 2, size.y / 2 * 0.2),
      text: "Score: $_playerScore",
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          fontFamily: 'Game',
          color: Colors.white,
        ),
      ),
    );

    text.position.x -= text.size.x / 2;

    return text;
  }

  int getLifespan() {
    return spaceship.getLifespan();
  }

  SpawnComponent _createAsteroids() {
    return SpawnComponent.periodRange(
      factory: (index) {
        if (index % 2 == 0) {
          return Asteroid(size: Vector2.all(32));
        } else if (index % 3 == 0) {
          return Asteroid(size: Vector2.all(64));
        } else {
          return Asteroid(size: Vector2.all(48));
        }
      },
      minPeriod: .2,
      maxPeriod: 2,
      area: Rectangle.fromLTWH(0, 0, size.x, -32),
    );
  }

  Future<void> _createParallaxBackground() async {
    final parallax = [
      ParallaxImageData(ImageAssets.background),
      ParallaxImageData(ImageAssets.stars),
      ParallaxImageData(ImageAssets.starsfront),
      ParallaxImageData(ImageAssets.starsfront)
    ];

    final parallaxComponent = await loadParallaxComponent(
      parallax,
      baseVelocity: Vector2(0, -0.05),
      repeat: ImageRepeat.repeat,
      velocityMultiplierDelta: Vector2(0, 4),
    );
    add(parallaxComponent);
  }

  int getScore() {
    return _playerScore;
  }

  void startGame() {
    overlays.remove(MainMenu.id);
    resumeEngine();
  }

  void restart() {
    _playerScore = 0;
    spaceship.reset();
    resumeEngine();
    overlays.remove(GameOver.id);
  }
}
