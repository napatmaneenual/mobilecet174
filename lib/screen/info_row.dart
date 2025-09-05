import 'package:flutter/material.dart';

// วิดเจ็ตย่อยสำหรับแสดงไอคอนและข้อความในแถวเดียวกัน
class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const InfoRow({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[700], size: 18),
        const SizedBox(width: 8.0),
        Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[800]),
        ),
      ],
    );
  }
}
