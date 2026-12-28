import 'package:flutter/material.dart';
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
      backgroundColor: const Color(0xffF5F7FA),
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
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good evening',
                        style: TextStyle(
                          color: Color(0xff5B6778),
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Ammar Hazem',
                        style: TextStyle(
                          color: Color(0xff12233F),
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xff12233F),
                    child: Text(
                      'AM',
                      style: TextStyle(
                        color: Colors.white,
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
                    color: const Color(0xff12233F),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.qr_code_2,
                          size: 28,
                          color: Color(0xff12233F),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Show emergency QR',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Opaque token. No medical data stored on it.',
                              style: TextStyle(
                                color: Color(0xffC5D0E0),
                                fontSize: 12,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.white),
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
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xffE3E8EF)),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'BLOOD GROUP',
                              style: TextStyle(
                                color: Color(0xff5B6778),
                                fontSize: 10,
                                letterSpacing: 0.6,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'A+',
                              style: TextStyle(
                                color: Color(0xffC8102E),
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
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xffE3E8EF)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'PROFILE',
                              style: TextStyle(
                                color: Color(0xff5B6778),
                                fontSize: 10,
                                letterSpacing: 0.6,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Complete',
                              style: TextStyle(
                                color: Color(0xff12233F),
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
                                color: Color(0xff1E9E6A),
                                backgroundColor: Color(0xffE3E8EF),
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              '86% filled in',
                              style: TextStyle(
                                color: Color(0xff5B6778),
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
                title: 'Allergies',
                items: const ['Penicillin', 'Peanuts'],
                chipColor: const Color(0xffFDECEF),
                chipTextColor: const Color(0xff8A0A20),
                onEdit: () {},
              ),
              const SizedBox(height: 10),
              SectionCard(
                title: 'Chronic conditions',
                items: const ['Asthma'],
                chipColor: const Color(0xffE6EEFA),
                chipTextColor: const Color(0xff12233F),
                onEdit: () {},
              ),
              const SizedBox(height: 10),
              SectionCard(
                title: 'Active prescriptions',
                items: const ['Salbutamol inhaler'],
                chipColor: const Color(0xffE6EEFA),
                chipTextColor: const Color(0xff12233F),
                onEdit: () {},
              ),
              const SizedBox(height: 10),
              SectionCard(
                title: 'Emergency contacts',
                items: const ['Omar Hassan · Brother', 'Mona Ali · Mother'],
                chipColor: const Color(0xffE3F5EE),
                chipTextColor: const Color(0xff0F6B4A),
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
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xffC8102E),
        unselectedItemColor: const Color(0xff5B6778),
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shield_outlined),
            label: 'Passport',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_2), label: 'My QR'),
          BottomNavigationBarItem(
            icon: Icon(Icons.warning_amber_rounded),
            label: 'SOS',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.water_drop_outlined),
            label: 'Donate',
          ),
        ],
      ),
    );
  }
}