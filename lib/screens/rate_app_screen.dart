import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RateAppScreen extends StatelessWidget {
  const RateAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Rate This App',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Text(
          '⭐ Rating feature coming soon!',
          style: GoogleFonts.poppins(fontSize: 16),
        ),
      ),
    );
  }
}
