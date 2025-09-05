import 'package:flutter/material.dart';

class ServiceItem {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;
  String? link;
  final Color color;

  ServiceItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
    this.link,
    required this.color,
  });
}