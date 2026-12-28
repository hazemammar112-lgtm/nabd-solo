import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
import 'package:nabd_plus/features/passport/ui/widgets/ContactCard.dart';
import 'package:nabd_plus/features/passport/ui/widgets/OutlineAddButton.dart';
import 'package:nabd_plus/core/widgets/PrimaryButton.dart';
import 'package:nabd_plus/core/widgets/StepProgressBar.dart';
import 'package:nabd_plus/features/passport/ui/screens/review_passport.dart';

class EmergencyContacts extends StatelessWidget {
  const EmergencyContacts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StepProgressBar(currentStep: 2, title: 'passport.step.emergency_contacts'.tr()),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Text(
                      'emergency.who_should_we_tell'.tr(),
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'emergency.contacts_description'.tr(),
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ContactCard(
                      name: 'Omar Hassan',
                      details: 'Brother · 010 0000 0001',
                      onEdit: () {},
                    ),
                    const SizedBox(height: 12),
                    ContactCard(
                      name: 'Mona Ali',
                      details: 'Mother · 010 0000 0002',
                      onEdit: () {},
                    ),

                    const SizedBox(height: 12),
                    OutlineAddButton(
                      text: 'emergency.add_another_contact'.tr(),
                      onPressed: () {},
                    ),
                    SizedBox(height: 270),

                    PrimaryButton(
                      text: 'common.continue'.tr(),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ReviewPassport(),
                          ),
                        ); 
                      },
                    ),
                    SizedBox(height: 10),
                    Center(child: Text('emergency.back_to_medical_basics'.tr())),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
