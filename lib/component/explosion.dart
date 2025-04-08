import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:spaceship/assets.dart';
import 'package:spaceship/spaceship_game.dart';

class Explosion extends SpriteAnimationComponent
    with HasGameReference<SpaceshipGame> {
  Explosion({super.position, super.size})
      : super(
          anchor: Anchor.center,
          removeOnFinish: true,
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    animation = await game.loadSpriteAnimation(
      ImageAssets.explosion,
      SpriteAnimationData.sequenced(
        amount: 6,
        stepTime: 0.1,
        textureSize: Vector2.all(32),
        loop: false,
      ),
    );
    add(CircleHitbox(collisionType: CollisionType.passive));
  }
}
