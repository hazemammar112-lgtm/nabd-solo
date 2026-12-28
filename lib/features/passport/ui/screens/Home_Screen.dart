import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
import 'package:nabd_plus/features/passport/ui/widgets/Section_Card.dart';
import 'package:nabd_plus/features/emergency/ui/screens/EmergencyQrScreen.dart';
import 'package:nabd_plus/features/emergency/ui/screens/SosScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'home.greeting'.tr(),
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Ammar Hazem',
                        style: TextStyle(
                          color: AppColors.navy,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.navy,
                    child: Text(
                      'AM',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      context.setLocale(
                        Locale(context.locale.languageCode == 'en' ? 'ar' : 'en'),
                      );
                    },
                    child: Text(
                      context.locale.languageCode == 'en' ? '\u0639' : 'EN',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EmergencyQrScreen(),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.navy,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.qr_code_2,
                          size: 28,
                          color: AppColors.navy,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'home.show_emergency_qr'.tr(),
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'home.qr_token_note'.tr(),
                              style: TextStyle(
                                color: AppColors.lightGrey,
                                fontSize: 12,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: AppColors.white),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'home.blood_group'.tr(),
                              style: TextStyle(
                                color: AppColors.textGrey,
                                fontSize: 10,
                                letterSpacing: 0.6,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'A+',
                              style: TextStyle(
                                color: AppColors.red,
                                fontSize: 36,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'home.profile'.tr(),
                              style: TextStyle(
                                color: AppColors.textGrey,
                                fontSize: 10,
                                letterSpacing: 0.6,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'home.profile_complete'.tr(),
                              style: TextStyle(
                                color: AppColors.navy,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: const LinearProgressIndicator(
                                value: 0.86,
                                minHeight: 6,
                                color: AppColors.green,
                                backgroundColor: AppColors.border,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'home.percent_filled'.tr(),
                              style: TextStyle(
                                color: AppColors.textGrey,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              SectionCard(
                title: 'passport.allergies_label'.tr(),
                items: const ['Penicillin', 'Peanuts'],
                chipColor: AppColors.pink,
                chipTextColor: AppColors.redDarker,
                onEdit: () {},
              ),
              const SizedBox(height: 10),
              SectionCard(
                title: 'passport.chronic_label'.tr(),
                items: const ['Asthma'],
                chipColor: AppColors.blueLight,
                chipTextColor: AppColors.navy,
                onEdit: () {},
              ),
              const SizedBox(height: 10),
              SectionCard(
                title: 'passport.prescriptions_label'.tr(),
                items: const ['Salbutamol inhaler'],
                chipColor: AppColors.blueLight,
                chipTextColor: AppColors.navy,
                onEdit: () {},
              ),
              const SizedBox(height: 10),
              SectionCard(
                title: 'passport.review.emergency_contacts'.tr(),
                items: const ['Omar Hassan · Brother', 'Mona Ali · Mother'],
                chipColor: AppColors.greenLight,
                chipTextColor: AppColors.greenDark,
                onEdit: () {},
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const EmergencyQrScreen(),
              ),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SosScreen()),
            );
          } else {
            setState(() => currentIndex = index);
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.red,
        unselectedItemColor: AppColors.textGrey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.shield_outlined),
            label: 'nav.passport'.tr(),
          ),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_2), label: 'nav.my_qr'.tr()),
          BottomNavigationBarItem(
            icon: Icon(Icons.warning_amber_rounded),
            label: 'nav.sos'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.water_drop_outlined),
            label: 'nav.donate'.tr(),
          ),
        ],
      ),
    );
  }
}