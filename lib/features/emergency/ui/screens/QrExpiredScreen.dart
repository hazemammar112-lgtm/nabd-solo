import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
import 'package:nabd_plus/core/widgets/DarkAppBar.dart';
import 'package:nabd_plus/core/widgets/PrimaryButton.dart';

class QrExpiredScreen extends StatelessWidget {
  const QrExpiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy,
      appBar: DarkAppBar(title: 'emergency.qr_title'.tr()),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: AppColors.pink,
                        child: Icon(
                          Icons.access_time,
                          size: 32,
                          color: AppColors.red,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'emergency.expired_title'.tr(),
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'emergency.expired_description'.tr(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.lightGrey,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: PrimaryButton(
                text: 'emergency.generate_new_code'.tr(),
                onPressed: () {},
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
