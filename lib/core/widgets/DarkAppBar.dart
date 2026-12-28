import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';

class DarkAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DarkAppBar({
    super.key,
    required this.title,
    this.backgroundColor = AppColors.navy,
    this.foregroundColor = AppColors.white,
  });

  final String title;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleSpacing: 0,
      leadingWidth: 52,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: InkWell(
          onTap: () => Navigator.of(context).pop(),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: foregroundColor.withValues(alpha: 0.12),
            ),
            
            child: Icon(
              Icons.arrow_back_ios_new,
              size: 16,
              color: foregroundColor,
            ),
          ),
        ),
      ),
      title: Padding(
        padding: const EdgeInsets.only(left: 15),
        child: Text(
          title,
          style: TextStyle(
            color: foregroundColor,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}