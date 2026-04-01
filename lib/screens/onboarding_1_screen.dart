import 'package:flutter/material.dart';
import 'progress_indicator_custom.dart';

class OnBoarding1Screen extends StatelessWidget {
  final int currentIndex;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const OnBoarding1Screen({
    super.key,
    required this.currentIndex,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFF22C55E),
        ),

        Positioned(
          top: -120,
          left: -140,
          child: _buildCircle(380, Colors.white.withOpacity(0.07)),
        ),
        Positioned(
          top: -40,
          left: -90,
          child: _buildCircle(280, Colors.white.withOpacity(0.05)),
        ),
        Positioned(
          top: 40,
          left: -120,
          child: _buildCircle(340, Colors.white.withOpacity(0.04)),
        ),

        Positioned(
          right: 0,
          bottom: size.height * 0.07,
          child: Image.asset(
            'assets/images/onboarding_1.webp',
            width: size.width * 0.98,
            fit: BoxFit.contain,
          ),
        ),

        Positioned(
          top: 8,
          right: 12,
          child: SafeArea(
            child: TextButton(
              onPressed: onSkip,
              child: const Text(
                'Skip',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),

        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            height: size.height * 0.30,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
            decoration: const BoxDecoration(
              color: Color(0xFFF4F4F4),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 6),
                const Text(
                  'Discover Local Flavors',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Explore a variety of homemade dishes, fresh\n'
                  'produce, and delightful snacks. Our community\n'
                  'members are ready to share their culinary\n'
                  'creations with you!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: Color(0xFF9A9A9A),
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ProgressIndicatorCustom(
                      currentIndex: currentIndex,
                      total: 3,
                    ),
                    SizedBox(
                      width: 118,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: onNext,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF23B857),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Next',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}