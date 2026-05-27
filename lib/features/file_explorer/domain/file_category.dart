import 'package:flutter/material.dart';

class FileCategory {
  const FileCategory({
    required this.name,
    required this.countLabel,
    required this.icon,
    required this.color,
  });

  final String name;
  final String countLabel;
  final IconData icon;
  final Color color;
}
