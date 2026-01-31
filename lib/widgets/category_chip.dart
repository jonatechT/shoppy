import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  final String title;

  const CategoryChip({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(title),
        backgroundColor: Colors.green.shade100,
        labelStyle: const TextStyle(color: Colors.black),
      ),
    );
  }
}
