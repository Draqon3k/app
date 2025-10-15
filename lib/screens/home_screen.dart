import 'package:flutter/material.dart';
import '../widgets/continue_watching_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/course_card.dart';
import '../widgets/section_header.dart';
import 'package:google_fonts/google_fonts.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: <Widget>[

              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Welcome Sidra",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Image.asset(
                    "assets/images/clopote.png",
                    width: 16.67,
                    height: 17.92,
                  ),
                ],
              ),



              const SizedBox(height: 10),

//  Search bar (icon dreapta)
              SizedBox(
                height: 30,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search",
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: "Plus Jakarta Sans",
                      letterSpacing: 1.0,
                    ),
                    suffixIcon: const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(
                        Icons.search,
                        size: 18,
                        color: Colors.grey,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: const BorderSide(
                        width: 2,
                        color: Colors.grey,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: const BorderSide(
                        width: 1.5,
                        color: Colors.grey,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: const BorderSide(
                        width: 1.5,
                        color: Colors.teal,
                      ),
                    ),
                    isDense: true,
                  ),
                  textAlignVertical: TextAlignVertical.center,
                ),
              ),
              const SizedBox(height: 20),


              // Continue Watching
              const SectionHeader(title: "Continue Watching"),
              const ContinueWatchingCard(
                title: "UI/UX Design Essentials",
                subtitle: "Tech Innovation University",
                rating: 4.9,
                progress: 0.79,
                image: "assets/images/uiux.png",
              ),
              const ContinueWatchingCard(
                title: "Graphic Design Fundamentals",
                subtitle: "Creative Arts Institute",
                rating: 4.7,
                progress: 0.35,
                image: "assets/images/graphic.png",
              ),

              const SizedBox(height: 10),

              // Categories
              const SectionHeader(title: "Categories", showSeeAll: true),
              Wrap(
                spacing: 8,
                children: const [
                  CategoryChip(title: "Graphic Design"),
                  CategoryChip(title: "User Interface"),
                  CategoryChip(title: "User Experience"),
                ],
              ),

              const SizedBox(height: 10),

              // Suggestions for You
              const SectionHeader(
                  title: "Suggestions for You", showSeeAll: true),
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: const [
                    CourseCard(
                      title: "Typography and Layout Design",
                      subtitle: "Visual Communication College",
                      rating: 4.7,
                      image: "assets/images/typo.png",
                    ),
                    CourseCard(
                      title: "Branding and Identity Design",
                      subtitle: "Innovation Design School",
                      rating: 4.4,
                      image: "assets/images/branding.png",
                    ),
                    CourseCard(
                      title: "Web Design Fundamentals",
                      subtitle: "Web Development Institute",
                      rating: 4.3,
                      image: "assets/images/web.png",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Top Courses
              const SectionHeader(title: "Top Courses", showSeeAll: true),
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: const [
                    CourseCard(
                      title: "Animation and Motion Graphics",
                      subtitle: "Institute of Digital Arts",
                      rating: 4.7,
                      image: "assets/images/animation.png",
                    ),
                    CourseCard(
                      title: "Game Design and Development",
                      subtitle: "Game Development Academy",
                      rating: 4.6,
                      image: "assets/images/game.png",
                    ),
                    CourseCard(
                      title: "Product Design and Innovation",
                      subtitle: "Product Design Institute",
                      rating: 4.9,
                      image: "assets/images/product.png",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
