import 'package:flutter/painting.dart';

class AccCardModel {
  final String id;
  final String text;
  final String category;
  final String icon;
  final Color iconBackColor;

  const AccCardModel({
    required this.id,
    required this.text,
    required this.category,
    required this.icon,
    required this.iconBackColor,
  });

  AccCardModel copyWith({String? id}) {
    return AccCardModel(
      id: id ?? this.id,
      text: text,
      category: category,
      icon: icon,
      iconBackColor: iconBackColor,
    );
  }
}
