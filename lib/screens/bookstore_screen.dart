import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BookstoreScreen extends StatelessWidget {
  const BookstoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bookstore',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Text(
          '🏪 Bookstore coming soon!',
          style: GoogleFonts.poppins(fontSize: 16),
        ),
      ),
    );
  }
}
