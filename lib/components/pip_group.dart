import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flappy_bird/components/pipe.dart';
import 'package:flappy_bird/game/assets.dart';
import 'package:flappy_bird/game/configuration.dart';
import 'package:flappy_bird/game/flappy_bird.dart';
import 'package:flappy_bird/game/pipe_position.dart';
import 'package:flutter/material.dart';

class PipeGroup extends PositionComponent with HasGameReference<FlappyBird>{
  PipeGroup();

  final _random = Random();

  @override
  Future<void> onLoad() async{
    position.x = game.size.x;

    final heightMinusGround = game.size.y - Config.groundHeight;
    final spacing = 150 +  _random.nextDouble() * (heightMinusGround / 10);
    final centerY = spacing + _random.nextDouble() * (heightMinusGround - spacing);


    addAll([
      Pipe(pipePosition: PipePosition.top, height: centerY - spacing /2),
      Pipe(pipePosition: PipePosition.bottom, height: heightMinusGround - (centerY + spacing /2)),
    ]);
  }

  @override
  void update(double dt){
    super.update(dt);
    position.x -= Config.gameSpeed * dt;

    if(position.x < -20){
      removeFromParent();
      updateScore();
      //debugPrint("gay");
    }
    if(game.isHit){
      removeFromParent();
      game.bird.score = 0;
      game.isHit = false;
    }
    
  }

  void updateScore() {
    game.bird.score += 1;
    FlameAudio.play(Assets.point);
  }
}