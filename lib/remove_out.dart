import 'package:flame/components.dart';

mixin RemoveFromScreen on PositionComponent {
  void removeFromParentIfOutOfScreen(Vector2 gameSize) {
    if (position.x < 0 ||
        position.x > gameSize.x ||
        position.y < -20 ||
        position.y > gameSize.y) {
      removeFromParent();
    }
  }
}
