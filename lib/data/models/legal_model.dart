import 'package:flutter/material.dart';

class LegalClauseModel {
  final String num;
  final String title;
  final IconData? icon;
  final List<String> items;

  const LegalClauseModel({
    required this.num,
    required this.title,
    this.icon,
    required this.items,
  });
}
