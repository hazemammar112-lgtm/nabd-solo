import 'package:flutter/material.dart';
import 'package:nabd_plus/core/constants/app_colors.dart';
// import 'package:nabd_plus/features/emergency/ui/screens/LocationOffScreen.dart';
// import 'package:nabd_plus/features/emergency/ui/screens/QrExpiredScreen.dart';
// import 'package:nabd_plus/features/emergency/ui/screens/SosScreen.dart';
import 'package:nabd_plus/features/splash/ui/screens/Splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nabd+',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor:AppColors.red ),
      ),
      home:  Splashscreen(),

      
    );
  }
}