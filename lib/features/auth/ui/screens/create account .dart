import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
import 'package:nabd_plus/core/widgets/AccountLinkText.dart';
import 'package:nabd_plus/core/widgets/AppTextfield.dart';
import 'package:nabd_plus/core/widgets/PrimaryButton.dart';
import 'package:nabd_plus/core/widgets/RoleInfoCard.dart';
import 'package:nabd_plus/features/auth/ui/screens/SignInScreen.dart';
import 'package:nabd_plus/features/passport/ui/screens/create_passport.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

bool agreed = true;

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: InkWell(
            onTap: () => Navigator.of(context).pop(),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: AppColors.navy,
              ),
            ),
          ),
        ),
        leadingWidth: 52,
        title: Padding(
          padding: EdgeInsets.only(left: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'auth.create_account'.tr(),
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'auth.step_your_details'.tr(),
                style: TextStyle(color: AppColors.textGrey, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      RoleInfoCard(
                        label: 'auth.creating_account_as'.tr(),
                        role: 'role.general_user'.tr(),
                        onChange: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(height: 18),
                      AppTextField(
                        label: 'auth.full_name'.tr(),
                        hint: 'Sara Hassan',
                      ),
                      const SizedBox(height: 14),
                      AppTextField(
                        label: 'common.email'.tr(),
                        hint: 'sara.hassan@example.com',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 14),
                      AppTextField(
                        label: 'auth.mobile_number'.tr(),
                        hint: '+20 10 0000 0000',
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 14),
                      AppTextField(
                        label: 'common.password'.tr(),
                        hint: '••••••••••',
                        obscureText: true,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'auth.password_hint'.tr(),
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 11,
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 20,
                            width: 20,
                            child: Checkbox(
                              value: agreed,
                              onChanged: (v) =>
                                  setState(() => agreed = v ?? false),
                              activeColor: AppColors.red,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              side: const BorderSide(
                                color: AppColors.lightGrey,
                                width: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'auth.terms_agreement'.tr(),
                              style: TextStyle(
                                color: AppColors.textDark,
                                fontSize: 12,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
              PrimaryButton(
                text: 'auth.create_account'.tr(),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CreatePassport(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              AccountLinkText(
                questionText: 'welcome.already_have_account'.tr(),
                linkText: 'common.sign_in'.tr(),
                onLinkTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignInScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),



              
            ],
          ),
        ),
      ),
    );
  }
}
