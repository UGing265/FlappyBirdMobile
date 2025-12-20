import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flappy_bird/components/background.dart';
import 'package:flappy_bird/components/bird.dart';
import 'package:flappy_bird/components/ground.dart';
import 'package:flappy_bird/components/pip_group.dart';
import 'package:flappy_bird/game/configuration.dart';
import 'package:flutter/material.dart';

class FlappyBird extends FlameGame with TapCallbacks, HasCollisionDetection {
  
  bool isBirdUp = false;
  late Bird bird;
  late TextComponent score;
  Timer interval = Timer(Config.pipeInterval, repeat: true);
  bool isHit = false;

  @override
  Future<void> onLoad() async {
    addAll([
      Background(),
      Ground(),
      bird = Bird(),
      score = buildScore(),

      ]);
    interval.onTick = () => add(PipeGroup());
  }

TextComponent buildScore(){
  return TextComponent(
    text: 'Score: 0',
    position: Vector2(size.x / 2, size.y / 2 * 0.2),
    anchor: Anchor.center,
    textRenderer: TextPaint(
      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, fontFamily: 'Game'),
    ),
  );
}

  @override
  void onTapDown(TapDownEvent event){
    super.onTapDown(event);
    bird.fly();
    isBirdUp = true;
    if(isBirdUp){
      bird.velocity = 50;
      isBirdUp = false;
    }
  }



  @override
  void update(double dt){
    super.update(dt);
    interval.update(dt);

    score.text = 'Score: ${bird.score}';
  }
}