import 'package:flutter/material.dart';

class CategoryModel {
  final String id;
  final String title;
  final IconData icon;
  final String image;
  final String imageDark;

  CategoryModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.image,
    required this.imageDark,
  });
}
