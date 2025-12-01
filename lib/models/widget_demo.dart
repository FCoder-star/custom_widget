import 'package:flutter/material.dart';

/// Model class representing a custom widget demo
/// Each demo showcases a different Flutter custom widget approach
class WidgetDemo {
  /// Display title for the demo
  final String title;

  /// Brief description of what this demo showcases
  final String description;

  /// Icon to display in the navigation list
  final IconData icon;

  /// The actual demo screen widget
  final Widget demoScreen;

  /// Method number (1-10) corresponding to formwork.md
  final int methodNumber;

  const WidgetDemo({
    required this.title,
    required this.description,
    required this.icon,
    required this.demoScreen,
    required this.methodNumber,
  });
}
