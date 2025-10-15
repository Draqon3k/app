import 'package:flutter/material.dart';
import '../screens/course_detail_screen.dart';

class CourseCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final double rating;
  final String image;

  const CourseCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.image,
  });

  @override
  State<CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<CourseCard> {
  bool _isSaved = false; // starea butonului (apasat/neapasat)

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          if (widget.title == "Typography and Layout Design") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CourseDetailScreen(),
              ),
            );
          }
        },

    child: Container(
      width: 150,
      height: 92,
      margin: const EdgeInsets.only(right: 12, top: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(16),
              bottom: Radius.circular(16),
            ),
            child: Stack(
              children: [
                Image.asset(
                  widget.image,
                  width: double.infinity,
                  height: 102,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isSaved = !_isSaved; // inversăm starea
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: _isSaved
                            ? const Color(0xFFFFFFFF).withOpacity(0.6) // fundal activ
                            : Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Image.asset(
                        _isSaved
                            ? 'assets/images/Save_1.png' // imaginea pentru activat
                            : 'assets/images/Save.png',  // imaginea pentru inactiv
                        width: 10,
                        height: 14,
                        color: _isSaved ? Color(0xFF00434C) : null, // schimbă și culoarea iconului
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 11)),
                const SizedBox(height: 4),
                Text(widget.subtitle,
                    style: TextStyle(color: Colors.grey[600], fontSize: 8)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFF00434C), size: 10),
                    const SizedBox(width: 4),
                    Text(widget.rating.toString(),
                        style: const TextStyle(fontSize: 7)),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    ),
    );
  }
}
