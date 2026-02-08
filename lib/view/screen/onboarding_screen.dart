import 'package:flutter/material.dart';
import 'package:qent/core/app_assets.dart';
import 'package:qent/view/screen/login_screen.dart';
import 'package:qent/view/widget/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          OnboardingPage(
            backgroundImage: AppAssets.onboardingBg1,
            title: 'welcome to\nQent',
            subtile: '',
            onGetStarted: () {},
          ),
          OnboardingPage(
            backgroundImage: AppAssets.onboardingBg2,
            title: 'Lets Start\nA New Experience\nWith Car rental',
            subtile:
                'Discover your next adventure with Qent. we’re here to provide you with a seamless car rental experience.\nLet’s get started on your journey.',
            showDots: true,
            onGetStarted: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
