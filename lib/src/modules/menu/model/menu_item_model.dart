import 'package:flutter/material.dart';

class MenuItemModel {
  final String title;
  final String? iconPath;
  final IconData? icon;

  const MenuItemModel({required this.title, this.iconPath, this.icon});
}
