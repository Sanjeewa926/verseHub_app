import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/theme_provider.dart';
import 'coins_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 🔝 Top Navigation Row
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 8,
              ),
              child: Row(
                children: [
                  // 🟤 Profile Button
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 4,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.person, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // 🟦 VerseHub Title
                  Text(
                    "VerseHub",
                    style: GoogleFonts.montserrat(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(width: 10),

                  // 🔍 Search Bar
                  Expanded(
                    child: Container(
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search...",
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                          icon: Padding(
                            padding: EdgeInsets.only(left: 8),
                            child: Icon(Icons.search),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),


                  // 💰  Button (Coins)
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CoinsScreen()),
                      );
                    },
                    child: const Text("C"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 📚 Book Section Placeholder (Horizontal Cards etc.)
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Example section
                    sectionTitle("Top Reads"),
                    horizontalBookList(),

                    sectionTitle("Continue Reading"),
                    horizontalBookList(),

                    sectionTitle("New for You"),
                    horizontalBookList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 🌗 Theme Toggle Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ThemeSwitcher.of(context).switchTheme();
        },
        backgroundColor: Colors.black,
        child: Text(
          isDarkMode ? "L" : "D",
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  // 📌 Helper widget: Section Title
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: GoogleFonts.montserrat(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // 📘 Helper widget: Horizontal Book Card List
  Widget horizontalBookList() {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 6,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return Container(
            width: 100,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 4,
                  offset: Offset(2, 2),
                ),
              ],
            ),
            child: Center(
              child: Text("Book ${index + 1}", textAlign: TextAlign.center),
            ),
          );
        },
      ),
    );
  }
}
