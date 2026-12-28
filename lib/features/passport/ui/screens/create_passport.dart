import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
import 'package:nabd_plus/features/passport/ui/widgets/AddChip.dart';
import 'package:nabd_plus/features/passport/ui/widgets/BloodTypeChip.dart';
import 'package:nabd_plus/core/widgets/PrimaryButton.dart';
import 'package:nabd_plus/core/widgets/StepProgressBar.dart';
import 'package:nabd_plus/features/passport/ui/widgets/TagChip.dart';
import 'package:nabd_plus/features/passport/ui/screens/EmergencyContacts.dart';

class CreatePassport extends StatefulWidget {
  const CreatePassport({super.key});

  @override
  State<CreatePassport> createState() => _CreatePassportState();
}

class _CreatePassportState extends State<CreatePassport> {
  final List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];
  int selectedBlood = 0;

  List<String> allergies = ['Penicillin', 'Peanuts'];
  List<String> chronic = ['Asthma'];
  List<String> prescriptions = ['Salbutamol inhaler'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StepProgressBar(currentStep: 1, title: 'Medical basics'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    const Text(
                      'Create your health passport',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Blood group',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    GridView.count(
                      crossAxisCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 7,
                      childAspectRatio: 1.7,
                      children: List.generate(bloodTypes.length, (index) {
                        return BloodTypeChip(
                          label: bloodTypes[index],
                          isSelected: selectedBlood == index,
                          onTap: () => setState(() => selectedBlood = index),
                        );
                      }),
                    ),

                    const SizedBox(height: 18),
                    const Text(
                      'Allergies',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in allergies)
                          TagChip(
                            label: item,
                            onRemove: () =>
                                setState(() => allergies.remove(item)),
                          ),
                        AddChip(onTap: () {}),
                      ],
                    ),

                    const SizedBox(height: 18),
                    const Text(
                      'Chronic illnesses',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in chronic)
                          TagChip(
                            label: item,
                            onRemove: () =>
                                setState(() => chronic.remove(item)),
                          ),
                        AddChip(onTap: () {}),
                      ],
                    ),

                    const SizedBox(height: 18),
                    const Text(
                      'Active prescriptions',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in prescriptions)
                          TagChip(
                            label: item,
                            onRemove: () =>
                                setState(() => prescriptions.remove(item)),
                          ),
                        AddChip(onTap: () {}),
                      ],
                    ),

                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.blueLightAlt,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: 18,
                            color: AppColors.blueGrey,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Your passport is stored encrypted. Only the parts your role allows are ever shown in an emergency.',
                              style: TextStyle(
                                color: AppColors.blueGrey,
                                fontSize: 12,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: PrimaryButton(
                text: 'Continue',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EmergencyContacts(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
