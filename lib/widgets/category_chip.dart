import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  final String title;

  const CategoryChip({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 116,
      child: Chip(
        label: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF00434C),
            fontSize: 11.35,
            fontWeight: FontWeight.w600,
            letterSpacing: .56,
          ),
        ),
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
          side: const BorderSide(
            color: Color(0xFF00434C),
            width: 1.5,
          ),
        ),
      ),
    );
  }
}
