import 'dart:ui';

class ReportModel {
  final String icon;
  final String title;
  final String amount;
  final Color color;
  final DateTime date; // <-- Add this

  ReportModel({
    required this.icon,
    required this.title,
    required this.amount,
    required this.color,
    required this.date,
  });
}
