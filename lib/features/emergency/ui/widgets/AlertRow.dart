import 'package:flutter/material.dart';

class AlertRow extends StatelessWidget {
  const AlertRow({
    super.key,
    required this.text,
    required this.count,
  });

  final String text;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          const Icon(Icons.check, size: 16, color: Color(0xff0B7A6B),fontWeight: FontWeight(750),),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xff12233F),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            count,
            style: const TextStyle(
              color: Color(0xff5B6778),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}