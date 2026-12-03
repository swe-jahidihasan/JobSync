import 'package:flutter/material.dart';

class CategoryItemModel {
  final String id;
  final String name;
  final String? imageAsset;
  final IconData? iconData;
  final Color? iconColor;

  const CategoryItemModel({
    required this.id,
    required this.name,
    this.imageAsset,
    this.iconData,
    this.iconColor,
  });
}
