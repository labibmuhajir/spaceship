import 'dart:async';
import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:spaceship/assets.dart';
import 'package:spaceship/remove_out.dart';

class Asteroid extends SpriteComponent with HasGameReference, RemoveFromScreen {
  final speed = 100.0;
  final images = [ImageAssets.asteroid, ImageAssets.asteroidx];
  final random = Random();

  Asteroid({super.position, super.size}) : super(anchor: Anchor.center);

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();
    sprite = await game.loadSprite(images[random.nextInt(2)]);
    add(CircleHitbox(collisionType: CollisionType.passive));
  }

  @override
  void update(double dt) async {
    super.update(dt);
    position.y += dt * speed;

    removeFromParentIfOutOfScreen(game.size);
  }
}
