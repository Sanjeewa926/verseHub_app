import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'become_author_screen.dart';
import 'library_screen.dart';
import 'wish_list_screen.dart'; // ✅ Make sure this file exists and class is correctly named
import 'promotions_screen.dart';
import 'bookstore_screen.dart';
import 'rate_app_screen.dart';
import 'contact_us_screen.dart';
import 'bookmark_screen.dart'; // හෝ project structure එකට අනුව
import 'public_chat_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object?>> options = [
      {'title': '📚 Library', 'screen': const LibraryScreen()},
      {'title': '⭐ Wish List', 'screen': const WishListScreen()},
      {'title': '💰 Promotions', 'screen': const PromotionsScreen()},
      {'title': '✍️ Become an Author', 'screen': const BecomeAuthorScreen()},
      {'title': '🏪 Bookstore', 'screen': const BookstoreScreen()},
      {'title': '🔖 Bookmarks', 'screen': const BookmarkScreen()},
      {'title': '💬 Community', 'screen': const PublicChatScreen()},
      {'title': '🏆 Leaderboard', 'screen': null},
      {'title': '⭐ Rate This App', 'screen': const RateAppScreen()},
      {'title': '📞 Contact Us', 'screen': const ContactUsScreen()},
      {'title': '📨 Invite Friends', 'screen': null},
      {'title': '🔒 Privacy Policy', 'screen': null},
      {'title': '🚪 Log Out', 'screen': null},
    ];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Profile',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/user.png'),
                ),
                const SizedBox(height: 12),
                Text(
                  'Lakmal Rajapaksha',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(),

                // Option Cards
                ...options.map(
                  (item) => ProfileOption(
                    title: item['title'] as String,
                    onTap: () {
                      if (item['screen'] != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => item['screen'] as Widget,
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '🚧 ${item['title']} screen coming soon!',
                              style: GoogleFonts.poppins(),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileOption extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const ProfileOption({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        title: Text(title, style: GoogleFonts.poppins(fontSize: 16)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
        onTap: onTap,
      ),
    );
  }
}
