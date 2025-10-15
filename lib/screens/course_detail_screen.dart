import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CourseDetailScreen extends StatefulWidget {
  const CourseDetailScreen({super.key});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  bool _isSaved = false; // starea bookmark/favorite

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.only(top: 32),
              child: Stack(
                children: [
                  ClipRRect(
                    child: Image.asset(
                      'assets/images/typo.png',
                      width: double.infinity,
                      height: 177,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    height: 177,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF018697).withOpacity(0.38), // culoarea de sus
                          const Color(0xFF00434C), // culoarea de jos
                        ],
                      ),
                    ),
                  ),

                  // 🔹 Icon Play în centru
                  Positioned.fill(
                    child: Center(
                      child: Image.asset(
                        'assets/images/player.png', // imaginea ta
                        width: 41, // setează dimensiunea dorită
                        height: 41,
                      ),
                    ),
                  ),


                  // 🔹 Icon Back în stânga sus
                  Positioned(
                    top: 8,
                    left: 16,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset(
                        'assets/images/back.png', // imaginea ta
                        width: 24,
                      ),
                    ),
                  ),


                  // 🔹 Bookmark/Favorite în dreapta sus
                  Positioned(
                    top: 8,
                    right: 16,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isSaved = !_isSaved;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: _isSaved
                              ? Colors.white.withOpacity(0.6)
                              : Colors.white.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Image.asset(
                          _isSaved
                              ? 'assets/images/Save_1.png'
                              : 'assets/images/Save.png',
                          width: 20,
                          height: 20,
                          color: _isSaved ? const Color(0xFF00434C) : null,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Typography and Layout Design',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF00434C),
                      letterSpacing: 1.05,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Visual Communication College',
                    style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF00707E),
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.28,),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // 🔹 Partea stângă: icon + text
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/om.png', // imaginea ta
                            width: 12,
                            height: 11,
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            '3.4k students already enrolled',
                            style: TextStyle(
                              fontSize: 8,
                              color: Color(0xFF00707E),
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.16,
                            ),
                          ),
                        ],
                      ),

                      // 🔹 Partea dreaptă: prețul
                      Text(
                        '35\$',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF00434C),
                          letterSpacing: 1.05,
                        ),
                      ),
                    ],
                  ),


                  const SizedBox(height: 20),
                  Text(
                    'Course Details',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF00434C),
                      letterSpacing: 0.9,
                    ),
                  ),
                  const SizedBox(height: 10),
                  RichText(
                    textAlign: TextAlign.justify,
                    text: TextSpan(
                      children: [
                        const TextSpan(
                          text:
                          "Visual Communication College’s Typography and Layout Design course explores the art and science of typography and layout composition. Learn how to effectively use typefaces, hierarchy, alignment, and grid systems to create visually compelling designs. ",
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.165,
                            height: 1.4,
                          ),
                        ),
                        TextSpan(
                          text: "Read more...",
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF00434C),
                          ),
                        ),
                      ],
                    ),
                  ),


                  const SizedBox(height: 20),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔸 Lectures
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/lecture.png',
                            width: 15,
                            height: 15,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                const Text(
                                  'Lectures',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF00434C),
                                    fontWeight: FontWeight.w700,
                                      letterSpacing: 0.7
                                  ),
                                ),
                                const Spacer(),
                                SizedBox(
                                  width: 120,
                                  child: const Text(
                                    '50+ Lectures',
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.6
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      //  Learning Time
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/time.png',
                            width: 15,
                            height: 15,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                const Text(
                                  'Learning Time',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF00434C),
                                    fontWeight: FontWeight.w700,
                                      letterSpacing: 0.7
                                  ),
                                ),
                                const Spacer(),
                                SizedBox(
                                  width: 120,
                                  child: const Text(
                                    '4 Weeks',
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.6
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // 🔸 Certification
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/certificate.png',
                            width: 15,
                            height: 15,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                const Text(
                                  'Certification',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF00434C),
                                    fontWeight: FontWeight.w700,
                                      letterSpacing: 0.7
                                  ),
                                ),
                                const Spacer(),
                                SizedBox(
                                  width: 120,
                                  child: const Text(
                                    'Online Certificate',
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.6
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),


                  const SizedBox(height: 20),
                  Text(
                    'Skills',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF00434C),
                      letterSpacing: 0.9
                    ),
                  ),
                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: const [
                      _SkillChip('Typography'),
                      _SkillChip('Layout composition'),
                      _SkillChip('Branding'),
                      _SkillChip('Visual communication'),
                      _SkillChip('Editorial design'),
                    ],
                  ),
                  const SizedBox(height: 60),

                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00434C),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text(
                      'ENROLL NOW',
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          letterSpacing: 0.32,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Center(
                    child: Text(
                      'Start your 7-day free trial',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 InfoTile și SkillChip rămân aceleași


class _SkillChip extends StatelessWidget {
  final String text;

  const _SkillChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text,
          style: const TextStyle(
            color: Color(0xFF00434C),
            fontSize: 12,
              fontWeight: FontWeight.w500,
          )),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFF00434C),
        ),
      ),
    );
  }
}
