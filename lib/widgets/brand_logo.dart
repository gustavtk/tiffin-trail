import 'package:flutter/material.dart';

import '../theme.dart';

// TiffinTrail brand mark: a three-tier tiffin box inside a rounded square.
// It is drawn with simple widgets, so it stays sharp at any size.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 120});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // handle
          Container(
            width: size * 0.26,
            height: size * 0.12,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: size * 0.035),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(size * 0.1),
              ),
            ),
          ),
          _tier(AppColors.saffron),
          _tier(Colors.white),
          _tier(AppColors.saffron),
        ],
      ),
    );
  }

  Widget _tier(Color color) {
    return Container(
      width: size * 0.52,
      height: size * 0.14,
      margin: EdgeInsets.only(bottom: size * 0.025),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * 0.05),
      ),
    );
  }
}
