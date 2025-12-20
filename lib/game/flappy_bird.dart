import 'package:flame/events.dart';
import 'package:flame/input.dart';
import 'package:flame/timer.dart';
import 'package:flame/game.dart';
import 'package:flappy_bird/components/background.dart';
import 'package:flappy_bird/components/bird.dart';
import 'package:flappy_bird/components/ground.dart';
import 'package:flappy_bird/components/pip_group.dart';
import 'package:flappy_bird/game/configuration.dart';

class FlappyBird extends FlameGame with TapCallbacks, HasCollisionDetection {
  
  late Bird bird;
  Timer interval = Timer(Config.pipeInterval, repeat: true);

  @override
  Future<void> onLoad() async {
    addAll([
      Background(),
      Ground(),
      bird = Bird(),
      ]);
    interval.onTick = () => add(PipeGroup());
  }


  @override
  void onTapDown(TapDownEvent event){
    super.onTapDown(event);
    bird.fly();
  }



  @override
  void update(double dt){
    super.update(dt);
    interval.update(dt);
  }
}