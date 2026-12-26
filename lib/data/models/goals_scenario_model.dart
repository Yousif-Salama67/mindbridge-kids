import 'package:material_ui/material_ui.dart';

class GoalsScenarioModel {
  final String id;
  final String category;
  final String title;
  final String subtitle;
  final String icon;
  final Color badgeColor;
  final Color iconBgColor;

  const GoalsScenarioModel({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.badgeColor,
    required this.iconBgColor,
  });
}
