import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
import 'package:nabd_plus/features/emergency/ui/widgets/AlertRow.dart';
import 'package:nabd_plus/core/widgets/DarkAppBar.dart';
import 'package:nabd_plus/features/emergency/ui/screens/LocationOffScreen.dart';

class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pink,
      appBar: DarkAppBar(
        title: 'emergency.sos_title'.tr(),
        backgroundColor: AppColors.pink,
        foregroundColor: AppColors.navy,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 15),
              Text(
                'sos.instruction'.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 36),
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LocationOffScreen(),
                      ),
                    );
                  },
                  child: Container(
                    height: 230,
                    width: 230,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.pinkMedium,
                    ),
                    child: Center(
                      child: Container(
                        height: 180,
                        width: 180,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.pinkDark,
                        ),
                        child: Center(
                          child: Container(
                            height: 130,
                            width: 130,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.red,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'sos.sos'.tr(),
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  'sos.hold_to_send'.tr(),
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Container(
                      height: 36,
                      width: 36,
                      decoration: BoxDecoration(
                        color: AppColors.tealLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.location_on_outlined,
                        size: 20,
                        color: AppColors.darkGreen,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'sos.gps_locked'.tr(),
                            style: TextStyle(
                              color: AppColors.greenDark,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'El-Gomhoria St., Mansoura',
                            style: TextStyle(
                              color: AppColors.navy,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'sos.gps_accuracy'.tr(),
                            style: TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'sos.will_be_alerted'.tr(),
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 10,
                        letterSpacing: 0.6,
                        fontWeight: FontWeight(700),
                      ),
                    ),
                    SizedBox(height: 6),
                    AlertRow(
                      text: 'sos.nearby_first_responders'.tr(),
                      count: '3 within 2 km',
                    ),
                    AlertRow(text: 'sos.registered_hospitals'.tr(), count: '2 nearest'),
                    AlertRow(
                      text: 'sos.your_emergency_contacts'.tr(),
                      count: '2 people',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.white,
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'sos.report_for_someone_else'.tr(),
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'emergency.no_official_services'.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 10,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 22),
            ],
          ),
        ),
      ),
    );
  }
}
