import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_design/core/constants/app_colors.dart';
import 'package:netflix_design/presentation/widgets/netflix_button.dart';

class Navbar extends StatefulWidget {
  final double scrollOffset;

  const Navbar({super.key, required this.scrollOffset});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  @override
  Widget build(BuildContext context) {
    final double opacity = (widget.scrollOffset / 300).clamp(0, 1).toDouble();
    final bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: 20,
      ),
      color: Colors.black.withOpacity(opacity),
      child: Row(
        children: [
          // Logo
          Text(
            'NETFLIX',
            style: GoogleFonts.aclonica(
              color: AppColors.netflixRed,
              fontSize: 36,
              fontWeight: FontWeight.bold,
              letterSpacing: -1.6,
            ),
          ),
          const Spacer(),
          
          // Language Selector (Desktop only)
          if (!isMobile) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white54),
                borderRadius: BorderRadius.circular(4),
                color: Colors.black.withOpacity(0.4),
              ),
              child: const Row(
                children: [
                  Icon(Icons.language, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Text('English', style: TextStyle(color: Colors.white)),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_drop_down, color: Colors.white),
                ],
              ),
            ),
            const SizedBox(width: 20),
          ],
          
          // Sign In Button
          SizedBox(
            height: 40,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.netflixRed,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: const Text(
                'Sign In',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
