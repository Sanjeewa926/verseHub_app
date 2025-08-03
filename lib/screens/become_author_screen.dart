import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'become_author_screen.dart';


class BecomeAuthorScreen extends StatelessWidget {
  const BecomeAuthorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Become an Author',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Text(
          'Author registration coming soon!',
          style: GoogleFonts.poppins(fontSize: 16),
        ),
      ),
    );
  }
}
