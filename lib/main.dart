import 'dart:async';

import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(GameWidget(game: MyGame()));
}

class MyGame extends FlameGame {
  MyGame() : super(camera: CameraComponent(viewport: MaxViewport()));

  @override
  Future<void> onLoad() async {
    final map = await TiledComponent.load(
      'city_levels/map1.tmx',
      Vector2.all(16),
    );
    world.add(map);
  }
}
