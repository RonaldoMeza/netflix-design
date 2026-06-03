import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_design/core/constants/app_colors.dart';

class BenefitsSection extends StatelessWidget {
  const BenefitsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 600;
    final bool isTablet = size.width >= 600 && size.width < 1000;

    final benefits = [
      {
        'title': 'Enjoy on your TV',
        'desc': 'Watch on Smart TVs, PlayStation, Xbox, Chromecast, Apple TV, Blu-ray players, and more.',
        'icon': Icons.tv_rounded,
      },
      {
        'title': 'Download your shows to watch offline',
        'desc': 'Save your favorites easily and always have something to watch.',
        'icon': Icons.download_for_offline_rounded,
      },
      {
        'title': 'Watch everywhere',
        'desc': 'Stream unlimited movies and TV shows on your phone, tablet, laptop, and TV.',
        'icon': Icons.devices_rounded,
      },
      {
        'title': 'Create profiles for kids',
        'desc': 'Send kids on adventures with their favorite characters in a space made just for them—free with your membership.',
        'icon': Icons.face_rounded,
      },
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'More Reasons to Join',
            style: GoogleFonts.aclonica(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 4),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              mainAxisExtent: isMobile ? 220 : 300,
            ),
            itemCount: benefits.length,
            itemBuilder: (context, index) {
              return _BenefitCard(
                title: benefits[index]['title'] as String,
                desc: benefits[index]['desc'] as String,
                icon: benefits[index]['icon'] as IconData,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BenefitCard extends StatefulWidget {
  final String title;
  final String desc;
  final IconData icon;

  const _BenefitCard({
    required this.title,
    required this.desc,
    required this.icon,
  });

  @override
  State<_BenefitCard> createState() => _BenefitCardState();
}

class _BenefitCardState extends State<_BenefitCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered ? AppColors.netflixRed.withOpacity(0.5) : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: AppColors.netflixRed.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 5,
              ),
          ],
        ),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.title,
                style: GoogleFonts.aclonica(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.desc,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.lightGray,
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.bottomRight,
                child: Icon(
                  widget.icon,
                  size: 48,
                  color: AppColors.netflixRed.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
