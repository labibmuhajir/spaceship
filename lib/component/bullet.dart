import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:spaceship/component/asteroid.dart';
import 'package:spaceship/component/explosion.dart';
import 'package:spaceship/remove_out.dart';
import 'package:spaceship/spaceship_game.dart';

class Bullet extends PositionComponent
    with HasGameReference<SpaceshipGame>, RemoveFromScreen, CollisionCallbacks {
  static const double defaultSpeed = 10.0;
  static const int defaultDemage = 1;
  static const int defaultHealth = 1;

  final Vector2 _velocity;

  final double _speed;

  final int? _health;

  final int? _damage;

  Bullet(this._velocity, this._speed, Vector2 position)
      : _health = defaultHealth,
        _damage = defaultDemage,
        super(
          size: Vector2.all(4),
          position: position,
          anchor: Anchor.center,
        );

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRect(size.toRect(), Paint()..color = Colors.red);
  }

  @override
  void update(double dt) {
    position.add(_velocity * dt * _speed);

    removeFromParentIfOutOfScreen(game.size);
  }

  @override
  void onCollisionStart(
      Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Asteroid) {
      other.removeFromParent();
      removeFromParent();
      game.addPlayerScore();
      game.add(
        Explosion(position: position, size: other.size * 2),
      );
    }
  }

  int get getDamage {
    return _damage ?? defaultDemage;
  }

  int get getHealth {
    return _health ?? defaultHealth;
  }
}
