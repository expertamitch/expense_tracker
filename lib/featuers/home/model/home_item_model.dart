
import 'dart:ui';

class HomeItemModel {
  final String icon;
  final String title;
  final String amount;
  final String percentage;
  final Color color;

  HomeItemModel(this.color, {
    required this.icon,
    required this.title,
    required this.amount,
    required this.percentage,
  });
}
