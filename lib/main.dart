import 'package:flame/game.dart';
import 'package:flappy_bird/game/flappy_bird.dart';
import 'package:flutter/material.dart';


void main() {
    final game = FlappyBird();
    
   runApp(
    GameWidget(game: game),
   );  
}
