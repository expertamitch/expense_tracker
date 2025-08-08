import 'dart:ui';

class ExpenseItem {
  final String title;
  final String icon;
  final double amount;
  final String category;
  final Color color;
  final String date;

  ExpenseItem({
    required this.title,
    required this.icon,
    required this.amount,
    required this.category,
    required this.color,
    required this.date,
  });
}