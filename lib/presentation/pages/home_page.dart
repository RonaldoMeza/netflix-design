import 'package:flutter/material.dart';
import 'package:netflix_design/presentation/sections/navbar.dart';
import 'package:netflix_design/presentation/sections/hero_section.dart';
import 'package:netflix_design/presentation/sections/trending_section.dart';
import 'package:netflix_design/presentation/sections/benefits_section.dart';
import 'package:netflix_design/presentation/sections/faq_section.dart';
import 'package:netflix_design/presentation/sections/footer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _scrollOffset = _scrollController.offset;
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Content
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                const HeroSection(),
                const SizedBox(height: 40),
                const TrendingSection(),
                const SizedBox(height: 40),
                const BenefitsSection(),
                const FAQSection(),
                const Footer(),
              ],
            ),
          ),
          
          // Navbar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Navbar(scrollOffset: _scrollOffset),
          ),
        ],
      ),
    );
  }
}
