import 'package:flutter/material.dart';
import '../models/activity_model.dart';
import 'activity_detail_content.dart'; // import วิดเจ็ตเนื้อหาที่คุณเปิดอยู่

// หน้าจอใหม่สำหรับแสดงรายละเอียดของกิจกรรม (เป็นโครงสร้างหลัก)
class ActivityDetailScreen extends StatelessWidget {
  final Activity activity;

  const ActivityDetailScreen({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(activity.title), // แสดงชื่อกิจกรรมบน AppBar
        backgroundColor: const Color(0xFF673AB7),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // แสดงรูปภาพกิจกรรมขนาดใหญ่
            Image.asset(
              activity.imagePath,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            // เรียกใช้วิดเจ็ตจาก Canvas เพื่อแสดงเนื้อหาทั้งหมด
            ActivityDetailContent(activity: activity),
          ],
        ),
      ),
    );
  }
}

