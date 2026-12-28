import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
import 'package:nabd_plus/core/widgets/DarkAppBar.dart';
import 'package:nabd_plus/core/widgets/PrimaryButton.dart';
// import 'package:nabd_plus/features/passport/ui/screens/create_passport.dart';

class LocationOffScreen extends StatelessWidget {
  LocationOffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: DarkAppBar(
        title: 'emergency.sos_title'.tr(),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.navy,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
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
                          backgroundColor: AppColors.yellowLight,
                          child: Icon(
                            Icons.location_off_outlined,
                            size: 32,
                            color: AppColors.amber,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'location.turn_on_location'.tr(),
                          style: TextStyle(
                            color: AppColors.navy,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'location.description'.tr(),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              PrimaryButton(text: 'location.turn_on_location_btn'.tr(), onPressed: () {}),

              SizedBox(height: 20),

              PrimaryButton(
                text: 'location.call_emergency_number'.tr(),
                color: AppColors.white,
                textColor: AppColors.black,
                onPressed: () {},
              ),

              SizedBox(height: 10),

              Text(
                "emergency.no_official_services".tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
