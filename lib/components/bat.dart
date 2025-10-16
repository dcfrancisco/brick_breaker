import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

import '../brick_breaker.dart';

class Bat extends PositionComponent
    with DragCallbacks, HasGameReference<BrickBreaker> {
  Bat({
    required this.cornerRadius,
    required super.position,
    required super.size,
  }) : super(anchor: Anchor.center, children: [RectangleHitbox()]);

  // Extra padding around the visible bat to make tapping easier on touch
  // devices. This creates an invisible hitbox larger than the drawn paddle.
  final double touchPadding = 24.0;

  @override
  Future<void> onLoad() async {
    // Add a larger, non-rendering hitbox to increase the touch target.
    // The existing RectangleHitbox added in the constructor covers the visible
    // paddle; this extra hitbox is slightly bigger and positioned so
    // taps near the paddle still count.
    add(
      RectangleHitbox(
        size: Vector2(size.x + touchPadding * 2, size.y + touchPadding * 2),
        position: Vector2(-touchPadding, -touchPadding),
        anchor: Anchor.topLeft,
      ),
    );
    await super.onLoad();
  }

  final Radius cornerRadius;

  final _paint = Paint()
    ..color = const Color(0xff1e6091)
    ..style = PaintingStyle.fill;

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size.toSize(), cornerRadius),
      _paint,
    );
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    super.onDragUpdate(event);
    // Keep the bat fully on-screen by clamping the center position so the
    // paddle's edges never go outside the play area.
    final halfWidth = size.x / 2;
    position.x = ((position.x + event.localDelta.x).clamp(
      halfWidth,
      game.width - halfWidth,
    )).toDouble();
  }

  void moveBy(double dx) {
    add(
      MoveToEffect(
        Vector2(
          ((position.x + dx).clamp(
            size.x / 2,
            game.width - size.x / 2,
          )).toDouble(),
          position.y,
        ),
        EffectController(duration: 0.1),
      ),
    );
  }
}
