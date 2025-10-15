import 'package:flutter/material.dart';

class ContinueWatchingCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final double progress;
  final double rating;

  const ContinueWatchingCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.progress,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 89,
      margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 5)
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 9),
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(5), bottomLeft: Radius.circular(5)),
            child: Image.asset(image, width: 87, height: 55, fit: BoxFit.cover),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF00434C)),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: Color(0xFF00707E), fontSize: 8),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Color(0xFF00434C), size: 10),
                      const SizedBox(width: 4),
                      Text(rating.toString(), style: const TextStyle(fontSize: 7)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: progress,
                    color: Colors.teal,
                    backgroundColor: Colors.grey[200],
                  ),
                  const SizedBox(height: 2),
                  const Spacer(), // forțează textul la partea de jos
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      "${(progress * 100).toInt()}% Completed",
                      style: const TextStyle(fontSize: 7, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
