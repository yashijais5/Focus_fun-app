import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Particle {
  Vector2 position;
  final Vector2 velocity;
  double alpha;
  final Color color;

  Particle(this.position, this.velocity, this.alpha, this.color);

  void update(double dt, double newAlpha) {
    position += velocity * dt;
    this.alpha = newAlpha.clamp(0.0, 1.0);
  }
}