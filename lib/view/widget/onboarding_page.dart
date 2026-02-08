import 'package:flutter/material.dart';
import 'package:qent/core/app_assets.dart';

class OnboardingPage extends StatelessWidget {
  final String backgroundImage;
  final String title;
  final String subtile;
  final bool showDots;
  final VoidCallback onGetStarted;

  const OnboardingPage({
    super.key,
    required this.backgroundImage,
    required this.title,
    required this.subtile,
    this.showDots = false,
    required this.onGetStarted,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: Image.asset(backgroundImage, fit: BoxFit.cover)),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentGeometry.topLeft,
                end: AlignmentGeometry.bottomCenter,

                colors: [
                  Colors.black.withValues(alpha: 0.85),
                  Colors.black.withValues(alpha: 0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 12),
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  //    Row(
                  child: Row(
                    children: [Image.asset(AppAssets.onboardingCarCircle)],
                  ),
                ),
                Spacer(), //يحط النص اسفل شي
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                if (subtile.isNotEmpty)
                  Text(
                    subtile,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                if (showDots)
                  Row(children: [_dot(true), SizedBox(width: 6), _dot(false)]),

                SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: onGetStarted,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),

                    child: Text(
                      "Get Started",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

_dot(bool active) {
  return Container(
    width: active ? 18 : 8,
    height: 8,
    decoration: BoxDecoration(
      color: active ? Colors.white : Colors.white38,
      borderRadius: BorderRadius.circular(4),
    ),
  );
}
