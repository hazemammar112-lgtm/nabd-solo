import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';

class NabdLogo extends StatelessWidget {
  const NabdLogo({
    super.key,
    this.height = 64,
    this.textColor = AppColors.white,
    this.plusColor = AppColors.coral,
  });

  final double height;
  final Color textColor;
  final Color plusColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: FittedBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset('assets/Vector.png', width: 30),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Image.asset(
                      'assets/vital_signs.png',
                      color: AppColors.red,
                      width: 60,
                      height: 55,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'NABD',
              style: TextStyle(
                color: textColor,
                fontSize: 60,
                fontWeight: FontWeight.w900,
              ),
            ),
            Icon(Icons.add, color: plusColor, size: 60),
          ],
        ),
      ),
    );
  }
}