import 'package:flutter/material.dart';
import 'progress_indicator_custom.dart';

class OnBoarding3Screen extends StatelessWidget {
  final int currentIndex;
  final VoidCallback onNext;

  const OnBoarding3Screen({
    super.key,
    required this.currentIndex,
    required this.onNext,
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
          right: -140,
          child: _buildCircle(380, Colors.white.withOpacity(0.07)),
        ),
        Positioned(
          top: -20,
          right: -80,
          child: _buildCircle(280, Colors.white.withOpacity(0.05)),
        ),
        Positioned(
          top: 90,
          right: -110,
          child: _buildCircle(340, Colors.white.withOpacity(0.04)),
        ),

        Positioned(
          left: 0,
          bottom: size.height * 0.069,
          child: Image.asset(
            'assets/images/onboarding_3.webp',
            width: size.width * 1.0,
            fit: BoxFit.contain,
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
                  'Easy and Safe Transactions',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Experience hassle-free transactions and a\n'
                  'secure environment for food sharing. Connect\n'
                  'with trustworthy neighbors, exchange meals,\n'
                  'and enjoy the convenience of our platform',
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
                      width: 160,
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
                          'Get Started',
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