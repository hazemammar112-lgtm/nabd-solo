import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
import 'package:nabd_plus/core/widgets/AccountLinkText.dart';
import 'package:nabd_plus/core/widgets/NabdLogo.dart';
import 'package:nabd_plus/core/widgets/PrimaryButton.dart';
import 'package:nabd_plus/features/onboarding/ui/widgets/RoleCard.dart';
import 'package:nabd_plus/features/auth/ui/screens/SignInScreen.dart';
import 'package:nabd_plus/features/auth/ui/screens/create%20account%20.dart';

class Welcomerole extends StatefulWidget {
  const Welcomerole({super.key});

  @override
  State<Welcomerole> createState() => _WelcomeroleState();
}

class _WelcomeroleState extends State<Welcomerole> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const NabdLogo(
          height: 28,
          textColor: AppColors.navy,
          plusColor: AppColors.red,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'welcome.title'.tr(),
              style: TextStyle(
                color: AppColors.darkNavy,
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'welcome.subtitle'.tr(),
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 14,
                height: 1.4,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 20),
            RoleCard(
              icon: Icons.shield_outlined,
              title: 'role.general_user'.tr(),
              description: 'welcome.role.general_user_desc'.tr(),
              isSelected: selectedIndex == 0,
              onTap: () => setState(() => selectedIndex = 0),
            ),
            const SizedBox(height: 10),
            RoleCard(
              icon: Icons.water_drop_outlined,
              title: 'welcome.role.volunteer_donor'.tr(),
              description: 'welcome.role.volunteer_donor_desc'.tr(),
              isSelected: selectedIndex == 1,
              onTap: () => setState(() => selectedIndex = 1),
            ),
            const SizedBox(height: 10),
            RoleCard(
              icon: Icons.add_circle_outline,
              title: 'welcome.role.healthcare_professional'.tr(),
              description: 'welcome.role.healthcare_professional_desc'.tr(),
              isSelected: selectedIndex == 2,
              onTap: () => setState(() => selectedIndex = 2),
            ),
            const SizedBox(height: 10),
            RoleCard(
              icon: Icons.bar_chart,
              title: 'welcome.role.system_operator'.tr(),
              description: 'welcome.role.system_operator_desc'.tr(),
              isSelected: selectedIndex == 3,
              onTap: () => setState(() => selectedIndex = 3),
            ),
            SizedBox(height: 120),

            PrimaryButton(
              text: 'common.continue'.tr(),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const CreateAccountScreen(),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.only(top: 9),
              child:               AccountLinkText(
                questionText: 'welcome.already_have_account'.tr(),
                linkText: 'common.sign_in'.tr(),
                onLinkTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignInScreen(),
                    ),
                  );
                },
                noteText:
                    'welcome.note_web_portal'.tr(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
