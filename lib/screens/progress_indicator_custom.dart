import 'package:flutter/material.dart';

class ProgressIndicatorCustom extends StatelessWidget {
  final int currentIndex;
  final int total;

  const ProgressIndicatorCustom({
    super.key,
    required this.currentIndex,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(total, (index) {
        final isActive = index == currentIndex;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.only(right: 4),
          width: isActive ? 42 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF23B857)
                : const Color(0xFFD9D9D9),
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }
}