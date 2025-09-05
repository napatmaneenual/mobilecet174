import 'package:flutter/material.dart';
import '../models/activity_model.dart';
import 'info_row.dart';

// วิดเจ็ตใหม่สำหรับแสดงเฉพาะส่วน "เนื้อหา" ของหน้ารายละเอียด
class ActivityDetailContent extends StatelessWidget {
  final Activity activity;

  const ActivityDetailContent({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    // ย้ายโค้ดส่วน Padding ที่แสดงเนื้อหาทั้งหมดมาไว้ที่นี่
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // แสดงชื่อกิจกรรมและรายละเอียด
          Text(
            activity.title,
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            activity.subtitle,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: Colors.grey[700]),
          ),
          const SizedBox(height: 16),
          const Divider(), // เส้นคั่น
          const SizedBox(height: 16),

          // ใช้ InfoRow ที่เรามีอยู่แล้วมาแสดงข้อมูล
          InfoRow(
            icon: Icons.category,
            text: 'ประเภท',
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              SizedBox(width: 25),
            Text(
            activity.category.displayName,
            style: TextStyle(
            fontSize: 18,
            ),),
            ],
          ),
          const SizedBox(height: 25),

          InfoRow(
            icon: Icons.calendar_today,
            text: 'วันที่และเวลา',
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              SizedBox(width: 25),
            Text(
            activity.dateTime,
            style: TextStyle(
            fontSize: 18,
            ),),
            ],
          ),
          const SizedBox(height: 25),

          InfoRow(
            icon: Icons.location_on,
            text: 'สถานที่',
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              SizedBox(width: 25),
            Text(
            activity.location,
            style: TextStyle(
            fontSize: 18,
            ),),
            ],
          ),
        ],
      ),
    );
  }
}
