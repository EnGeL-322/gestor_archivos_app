import 'package:flutter/material.dart';

class LifeArea {
  const LifeArea({
    required this.name,
    required this.score,
    required this.color,
    required this.icon,
    required this.focus,
  });

  final String name;
  final double score;
  final Color color;
  final IconData icon;
  final String focus;
}
