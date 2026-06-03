import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_design/core/constants/app_colors.dart';
import 'package:netflix_design/presentation/widgets/netflix_button.dart';
import 'package:netflix_design/presentation/widgets/netflix_text_field.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 800;

    return Container(
      height: size.height * 0.9,
      width: double.infinity,
      child: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: CachedNetworkImage(
              imageUrl: 'https://images.unsplash.com/photo-1626814026160-2237a95fc5a0?auto=format&fit=crop&q=80&w=2070',
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: Colors.black),
            ),
          ),
          
          // Overlay Gradient
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.3),
                    Colors.black.withOpacity(0.8),
                    Colors.black,
                  ],
                  stops: const [0.0, 0.4, 0.8, 1.0],
                ),
              ),
            ),
          ),
          
          // Content
          Center(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Unlimited movies, TV shows, and more',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.aclonica(
                      fontSize: isMobile ? 32 : 56,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, end: 0),
                  
                  const SizedBox(height: 20),
                  
                  Text(
                    'Starts at PEN 24.90. Cancel anytime.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 24,
                      color: Colors.white,
                    ),
                  ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.2, end: 0),
                  
                  const SizedBox(height: 30),
                  
                  Text(
                    'Ready to watch? Enter your email to create or restart your membership.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isMobile ? 16 : 20,
                      color: Colors.white,
                    ),
                  ).animate().fadeIn(delay: 400.ms, duration: 800.ms).slideY(begin: 0.2, end: 0),
                  
                  const SizedBox(height: 20),
                  
                  // CTA Form
                  isMobile 
                    ? Column(
                        children: [
                          const NetflixTextField(hintText: 'Email address'),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: NetflixButton(
                              text: 'Get Started',
                              onPressed: () {},
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          const Expanded(
                            flex: 3,
                            child: NetflixTextField(hintText: 'Email address'),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: NetflixButton(
                              text: 'Get Started',
                              onPressed: () {},
                            ),
                          ),
                        ],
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
