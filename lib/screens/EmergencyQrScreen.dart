import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/DarkAppBar.dart';

class EmergencyQrScreen extends StatelessWidget {
  const EmergencyQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xff12233F),
      appBar: DarkAppBar(title: 'Emergency QR'),
      body: SafeArea(child: SizedBox()),
    );
  }
}