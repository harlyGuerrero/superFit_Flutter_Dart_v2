import 'package:flutter/material.dart';
import 'progress_indicator_custom.dart';

class OnBoarding2Screen extends StatelessWidget {
  final int currentIndex;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const OnBoarding2Screen({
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
          left: -92,
          top: -306,
          child: _buildCircle(495, Colors.white.withOpacity(0.06)),
        ),

        Positioned(
          left: 36,
          top: -364,
          child: _buildCircle(422, Colors.white.withOpacity(0.07)),
        ),

        Positioned(
          left: 56,
          top: -224,
          child: _buildCircle(425, Colors.white.withOpacity(0.05)),
        ),

        Positioned(
          right: 0,
          bottom: size.height * 0.069,
          child: Image.asset(
            'assets/images/onboarding_2.webp',
            width: size.width * 1.0,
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
                  'Share and Earn Rewards',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Every shared meal brings you closer to exclusive\n'
                  'rewards. Contribute to a sustainable food-sharing\n'
                  'ecosystem and earn points to unlock exciting\n'
                  'benefits',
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