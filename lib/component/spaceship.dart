import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:spaceship/assets.dart';
import 'package:flutter/material.dart';
import 'package:spaceship/component/asteroid.dart';
import 'package:spaceship/component/bullet.dart';
import 'package:spaceship/component/explosion.dart';
import 'package:spaceship/component/heart.dart';
import 'package:spaceship/screen/game_over.dart';
import 'package:spaceship/spaceship_game.dart';

class Spaceship extends SpriteComponent
    with HasGameReference<SpaceshipGame>, CollisionCallbacks {
  final JoystickComponent joystick;
  final speed = 200.0;
  final RectangleComponent muzzle = RectangleComponent(
    size: Vector2(1, 1),
    paint: Paint()..color = Colors.transparent,
  );
  int _lifespan = 3;
  bool _safeState = false;

  Spaceship(this.joystick) : super();

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();

    await _setupSpaceship();
    _setupMuzzle();
    await _setupHealt();
  }

  @override
  void update(double dt) {
    _updatePositionByJoystick(dt);
    if (_lifespan < 1) {
      game.pauseEngine();
      game.overlays.add(GameOver.id);
    }
  }

  @override
  void onCollisionStart(
      Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Asteroid) {
      other.removeFromParent();
      onHitOtherObject(other);
    }

    if (other is Explosion) {
      onHitOtherObject(other);
    }
  }

  Future<void> _setupSpaceship() async {
    size = game.size / 8;
    sprite = await game.loadSprite(ImageAssets.spaceship);
    position = Vector2(game.size.x / 2, joystick.y);
    anchor = Anchor.center;
    add(RectangleHitbox());
    size.y = size.x * 1.1;
  }

  void fire() {
    final velocity = Vector2(0, -1);
    velocity.rotate(angle);
    final bullet = Bullet(
      velocity,
      250,
      muzzle.absolutePosition,
    );

    game.add(bullet);
  }

  void _setupMuzzle() {
    muzzle.position.x = size.x / 2 - muzzle.size.x;
    muzzle.position.y = size.y / 10;

    add(muzzle);
  }

  void _updatePositionByJoystick(double dt) {
    if (!joystick.delta.isZero()) {
      position.add(joystick.relativeDelta * dt * speed);
      angle = joystick.delta.screenAngle();
    }

    if (position.x < 0) {
      position.x = 0;
    } else if (position.x + size.x > game.size.x) {
      position.x = game.size.x - size.x;
    }

    if (position.y < 0) {
      position.y = 0;
    } else if (position.y + size.y > game.size.y) {
      position.y = game.size.y - size.y;
    }
  }

  void decreaseLifespan() {
    if (!_safeState) {
      _lifespan -= 1;
    }
  }

  int getLifespan() {
    return _lifespan;
  }

  Future<void> _setupHealt() async {
    for (var i = 1; i <= _lifespan; i++) {
      await game.add(
        Heart(
          i,
          position: Vector2(40.0 * i, 20),
          size: Vector2.all(
            32,
          ),
        ),
      );
    }
  }

  Future<void> onHitOtherObject(PositionComponent other) async {
    game.reduceScore();
    decreaseLifespan();
    _safeState = true;
    add(OpacityEffect.fadeOut(
        EffectController(
          alternate: true,
          duration: 0.1,
          repeatCount: 5,
        ), onComplete: () {
      _safeState = false;
    }));
  }

  void reset() {
    _lifespan = 3;
    angle = 0;
    position = Vector2(game.size.x / 2, joystick.y);
  }
}
