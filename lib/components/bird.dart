import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flappy_bird/game/assets.dart';
import 'package:flappy_bird/game/bird_movement.dart';
import 'package:flappy_bird/game/configuration.dart';
import 'package:flappy_bird/game/flappy_bird.dart';
import 'package:flutter/cupertino.dart';

class Bird extends SpriteGroupComponent<BirdMovement>
    with HasGameReference<FlappyBird>, CollisionCallbacks {
  Bird();

  int score = 0;
  double velocity = 50;

  @override
  Future<void> onLoad() async {
    final birdMidFlap = await game.loadSprite(Assets.birdMidFlap);
    final birdUpFlap = await game.loadSprite(Assets.birdUpFlap);
    final birdDownFlap = await game.loadSprite(Assets.birdDownFlap);

    size = Vector2(50, 40);
    position = Vector2(50, game.size.y / 2 - size.y / 2);
    sprites = {
      BirdMovement.middle: birdMidFlap,
      BirdMovement.up: birdUpFlap,
      BirdMovement.down: birdDownFlap,
    };
    current = BirdMovement.middle;

    add(RectangleHitbox());
  }

  void fly(){
    add(
      MoveByEffect(Vector2(0, Config.gravity),
      EffectController(duration: 0.2, curve: Curves.decelerate),
      onComplete: () => current = BirdMovement.down,
      ),
    );
    current = BirdMovement.up;
    FlameAudio.play(Assets.flying);
  }

  @override 
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ){
    super.onCollisionStart(intersectionPoints, other);
    debugPrint("collision Detected");
    gameOver();
  }

  void reset(){
    position = Vector2(50, game.size.y / 2 - size.y / 2);
    //score = 0;
  }

  void gameOver(){
    FlameAudio.play(Assets.collision);
    game.overlays.add('gameOver');
    game.pauseEngine();
    game.isHit = true;
  }

  @override
  void update(double dt){
    super.update(dt);
    velocity += Config.birdVelocity * 2 * dt;
    position.y += velocity * dt;
    if(position.y < 100){
      position.y = 100;
    }
  }
}