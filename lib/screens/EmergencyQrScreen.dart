import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/DarkAppBar.dart';
import 'package:qr_flutter/qr_flutter.dart';

class EmergencyQrScreen extends StatelessWidget {
  const EmergencyQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Color(0xff12233F),
      appBar: DarkAppBar(title: 'Emergency QR'),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 12),
              Text(
                'Let a responder scan this to open a short, role-limited emergency session.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xffC5D0E0),
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 20),


              Container(
  width: 220,
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
  ),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      QrImageView(
        data: 'nabd-demo-token',
        size: 188,
        padding: EdgeInsets.zero,
        eyeStyle: const QrEyeStyle(
          eyeShape: QrEyeShape.square,
          color: Color(0xff12233F),
        ),
        dataModuleStyle: const QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: Color(0xff12233F),
        ),
      ),
      const SizedBox(height: 12),
      const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.access_time, size: 14, color: Color(0xffC8102E)),
          SizedBox(width: 6),
          Text(
            'Expires in 04:32',
            style: TextStyle(
              color: Color(0xff12233F),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: const LinearProgressIndicator(
          value: 0.9,
          minHeight: 4,
          color: Color(0xffC8102E),
          backgroundColor: Color(0xffE3E8EF),
        ),
      ),
    ],
  ),
),
            ],
          ),
        ),
      ),
    );
  }
}