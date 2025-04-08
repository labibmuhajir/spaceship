import 'dart:async';

import 'package:flame/components.dart';
import 'package:spaceship/assets.dart';
import 'package:spaceship/spaceship_game.dart';

enum HeartState { full, empty }

class Heart extends SpriteGroupComponent<HeartState>
    with HasGameReference<SpaceshipGame> {
  final int heartIndex;

  Heart(this.heartIndex, {super.position, super.size});

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();

    final full = await game.loadSprite(
      ImageAssets.heart,
      srcSize: Vector2.all(32),
    );
    final empty =
        await game.loadSprite(ImageAssets.heartempty, srcSize: Vector2.all(32));

    sprites = {HeartState.empty: empty, HeartState.full: full};

    current = HeartState.full;
  }

  @override
  void update(double dt) {
    final life = game.getLifespan();

    if (life < heartIndex) {
      current = HeartState.empty;
    } else {
      current = HeartState.full;
    }
    super.update(dt);
  }
}
