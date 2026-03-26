import 'package:flutter/material.dart';

class Interest {
  final String name;
  final String englishName;
  final IconData icon;
  bool isSelected;

  Interest({
    required this.name,
    required this.englishName,
    required this.icon,
    this.isSelected = false,
  });
}

enum SatisfactionLevel {
  satisfied,
  neutral,
  unsatisfied,
}

extension SatisfactionExtension on SatisfactionLevel {
  String get name {
    switch (this) {
      case SatisfactionLevel.satisfied:
        return 'Hài lòng (Satisfied)';
      case SatisfactionLevel.neutral:
        return 'Bình thường (Neutral)';
      case SatisfactionLevel.unsatisfied:
        return 'Chưa hài lòng (Unsatisfied)';
    }
  }

  IconData get icon {
    switch (this) {
      case SatisfactionLevel.satisfied:
        return Icons.sentiment_satisfied_alt;
      case SatisfactionLevel.neutral:
        return Icons.sentiment_neutral;
      case SatisfactionLevel.unsatisfied:
        return Icons.sentiment_dissatisfied;
    }
  }
}
