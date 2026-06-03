import 'package:flutter/material.dart';
import 'package:netflix_design/core/constants/app_colors.dart';
import 'package:netflix_design/presentation/widgets/netflix_button.dart';
import 'package:netflix_design/presentation/widgets/netflix_text_field.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 600;
    final bool isTablet = size.width >= 600 && size.width < 1000;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60, vertical: 60),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CTA Final
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                children: [
                  const Text(
                    'Ready to watch? Enter your email to create or restart your membership.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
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
          
          const SizedBox(height: 80),
          
          const Text(
            'Questions? Call 0-800-00-111',
            style: TextStyle(color: AppColors.lightGray, fontSize: 16),
          ),
          const SizedBox(height: 30),
          
          // Links Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: isMobile ? 2 : (isTablet ? 3 : 4),
            childAspectRatio: isMobile ? 3.5 : 4.5,
            mainAxisSpacing: 0,
            crossAxisSpacing: 10,
            children: [
              _FooterLink(text: 'FAQ'),
              _FooterLink(text: 'Help Center'),
              _FooterLink(text: 'Account'),
              _FooterLink(text: 'Media Center'),
              _FooterLink(text: 'Investor Relations'),
              _FooterLink(text: 'Jobs'),
              _FooterLink(text: 'Ways to Watch'),
              _FooterLink(text: 'Terms of Use'),
              _FooterLink(text: 'Privacy'),
              _FooterLink(text: 'Cookie Preferences'),
              _FooterLink(text: 'Corporate Information'),
              _FooterLink(text: 'Contact Us'),
              _FooterLink(text: 'Speed Test'),
              _FooterLink(text: 'Legal Notices'),
              _FooterLink(text: 'Only on Netflix'),
            ],
          ),
          
          const SizedBox(height: 30),
          
          // Language Selector
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white54),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.language, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text('English', style: TextStyle(color: Colors.white)),
                SizedBox(width: 8),
                Icon(Icons.arrow_drop_down, color: Colors.white),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          const Text(
            'Netflix Peru',
            style: TextStyle(color: AppColors.lightGray, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  const _FooterLink({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: InkWell(
        onTap: () {},
        child: Text(
          text,
          style: const TextStyle(
            color: AppColors.lightGray,
            fontSize: 13,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }
}
