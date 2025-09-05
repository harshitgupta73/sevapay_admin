import 'package:sevapay_admin/model/service_item.dart';
import 'package:flutter/material.dart';

class SectionData {
  final String title;
  final List<ServiceItem> items;
  final IconData sectionIcon;
  final Color? color;

  SectionData({
    required this.title,
    required this.items,
    required this.sectionIcon,
    this.color,
  });
}